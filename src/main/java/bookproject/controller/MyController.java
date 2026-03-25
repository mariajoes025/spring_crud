package bookproject.controller;


import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.ModelAndView;

import bookproject.dao.BookDao;
import bookproject.model.Book;

@Controller
public class MyController {

	
	@RequestMapping("/i")
	@ResponseBody
	public String addbook(@ModelAttribute Book book) {
		
		System.out.println(book);
		BookDao bookDao=new BookDao();
	return	bookDao.insert(book);
		
	}
	

    // Delete Mapping (currently not used)
    @RequestMapping("/d")
    @ResponseBody
    public String delete() {
        return "book deleted";
    }

    // Fetch Book By Id
    @RequestMapping("/fid")
    public ModelAndView fetchById(@ModelAttribute Book bk) {

        BookDao bookDao = new BookDao();
        Book book = bookDao.fetchById(bk.getId());

        ModelAndView mv = new ModelAndView("fetch.jsp");
        mv.addObject("data", book);

        return mv;
    }

    // Delete Book By Id
    @RequestMapping("/did")
    public ModelAndView deleteById(@ModelAttribute Book bk) {

        BookDao bookDao = new BookDao();
        bookDao.deleteById(bk.getId());

        List<Book> list = bookDao.fetchAll();

        ModelAndView mv = new ModelAndView("fetchall.jsp");
        mv.addObject("data", list);

        return mv;
    }

    // Fetch All Books
    @RequestMapping("/fall")
    public ModelAndView fetchAll() {

        BookDao bookDao = new BookDao();
        List<Book> list = bookDao.fetchAll();

        ModelAndView mv = new ModelAndView("fetchall.jsp");
        mv.addObject("data", list);

        return mv;
    }

    // Delete All Books
    @RequestMapping("/dall")
    @ResponseBody
    public String deleteAll() {

        BookDao bookDao = new BookDao();
        return bookDao.deleteAll();
    }

    // Update Book
    @RequestMapping("/update")
    public ModelAndView edit(@ModelAttribute Book book) {

        BookDao bookDao = new BookDao();
        bookDao.edit(book);

        List<Book> list = bookDao.fetchAll();

        ModelAndView mv = new ModelAndView("fetchall.jsp");
        mv.addObject("data", list);

        return mv;
    }
}