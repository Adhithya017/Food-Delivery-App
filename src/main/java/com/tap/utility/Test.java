package com.tap.utility;

import java.util.List;

import com.tap.DAOImpl.OrderItemDAOImpl;
import com.tap.model.OrderItem;

public class Test {

	public static void main(String[] args) {

		OrderItemDAOImpl dao = new OrderItemDAOImpl();

		List<OrderItem> list = dao.getAllOrderItem();

		for (OrderItem item : list) {
			System.out.println(item);
		}
	}
}