package bookproject.dao;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Persistence;
import javax.persistence.Query;
import javax.persistence.TypedQuery;

import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import bookproject.model.Book;

public class BookDao {
EntityManagerFactory emf = Persistence.createEntityManagerFactory("dev1");
EntityManager em=emf.createEntityManager();
EntityTransaction et=em.getTransaction();



public String insert(Book book) {
	et.begin();
	em.persist(book);
	et.commit();
	return "Book added successsfully";
	
}

// Fetch Book By Id
public Book fetchById(int id) {
    return em.find(Book.class, id);
}

// Delete Book By Id
public String deleteById(int id) {

    Book book = em.find(Book.class, id);

    if (book == null) {
        return "No such book found";
    } else {
        et.begin();
        em.remove(book);
        et.commit();
        return "Book deleted successfully";
    }
}

// Fetch All Books
public List<Book> fetchAll() {

    TypedQuery<Book> q = em.createQuery("select b from Book b", Book.class);
    List<Book> list = q.getResultList();

    return list;
}

// Delete All Books
public String deleteAll() {

	Query q= em.createQuery("select b from Book b", Book.class);
    List<Book> list = q.getResultList();

    if (list.isEmpty()) {
        return "No data available";
    } else {

        et.begin();

        for (Book b : list) {
            em.remove(b);
        }

        et.commit();
        return "All books deleted";
    }
}

// Update Book
public void edit(Book book) {

    et.begin();
    em.merge(book);
    et.commit();
}

}
