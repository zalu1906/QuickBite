using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
//New Namespaces
using System.Data.SqlClient;
using System.Data;
using System.Configuration;

namespace QuickBite
{
    public class QuiteBite_bl
    {
        SqlConnection con;//For Connection
        SqlDataAdapter da;//Run time container
        DataSet ds;//Run time container to store data(Table)
        SqlCommand cmd;//Insert,Update,Delete

        string s = ConfigurationManager.ConnectionStrings["db"].ConnectionString;

        public SqlConnection getcon()
        {
            con = new SqlConnection(s);
            con.Open();
            return con;
        }

        //-----------------------------------------------
        //Registration & Login
        //-----------------------------------------------

        public void insert_reg(string nm, string eml, string mbl, string stid, string clg, string pwd, string role, string sts)
        {
            cmd = new SqlCommand("insert into reg_tbl(full_name,email,mobile,studentId,collage,password,role,status)values('" + nm + "','" + eml + "','" + mbl + "','" + stid + "','" + clg + "','" + pwd + "','" + role + "','" + sts + "')", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet select()
        {
            da = new SqlDataAdapter("select * from reg_tbl order by Id desc", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        //Retrive values Id wise
        public DataSet selectbyid(int id)
        {
            da = new SqlDataAdapter("select * from reg_tbl where Id='" + id + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public int checkemail(string eml)
        {
            cmd = new SqlCommand("select count(*) from reg_tbl where email='" + eml + "'", con);
            int i = Convert.ToInt32(cmd.ExecuteScalar());
            return i;
        }

        public DataSet selectbyemail(string eml, string pwd, string role)
        {
            da = new SqlDataAdapter("select * from reg_tbl where email='" + eml + "' AND password='" + pwd + "' AND role='" + role + "' AND status='Active'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet select_users(string search, string status)
        {
            if (search != "" && status != "All")
            {
                da = new SqlDataAdapter("select * from reg_tbl where (full_name like '%" + search + "%' OR email like '%" + search + "%' OR studentId like '%" + search + "%') AND status='" + status + "' order by Id desc", con);
            }
            else if (search != "")
            {
                da = new SqlDataAdapter("select * from reg_tbl where full_name like '%" + search + "%' OR email like '%" + search + "%' OR studentId like '%" + search + "%' order by Id desc", con);
            }
            else if (status != "All" && status != "")
            {
                da = new SqlDataAdapter("select * from reg_tbl where status='" + status + "' order by Id desc", con);
            }
            else
            {
                da = new SqlDataAdapter("select * from reg_tbl order by Id desc", con);
            }
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public void update_user_profile(int id, string nm, string mbl, string stid, string clg)
        {
            cmd = new SqlCommand("update reg_tbl set full_name='" + nm + "',mobile='" + mbl + "',studentId='" + stid + "',collage='" + clg + "' where Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void update_user_password(int id, string pwd)
        {
            cmd = new SqlCommand("update reg_tbl set password='" + pwd + "' where Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void update_user_status(int id, string sts)
        {
            cmd = new SqlCommand("update reg_tbl set status='" + sts + "' where Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void delete_user(int id)
        {
            cmd = new SqlCommand("delete from reg_tbl where Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        //-----------------------------------------------
        //Admin Start (Categories & Food)
        //-----------------------------------------------

        public void insert_category(string name, string desc, string icon, string img)
        {
            cmd = new SqlCommand("insert into cat_tbl(Cat_Name,Cat_Desc,Cat_Icon,Cat_Img)values('" + name + "','" + desc + "','" + icon + "','" + img + "')", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet select_categories()
        {
            da = new SqlDataAdapter("select c.*,(select count(*) from food_tbl f where f.Cat_Id=c.Cat_Id) as Dish_Count from cat_tbl c order by c.Cat_Id asc", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet select_categories_search(string search)
        {
            if (search != "")
            {
                da = new SqlDataAdapter("select c.*,(select count(*) from food_tbl f where f.Cat_Id=c.Cat_Id) as Dish_Count from cat_tbl c where c.Cat_Name like '%" + search + "%' OR c.Cat_Desc like '%" + search + "%' order by c.Cat_Id asc", con);
            }
            else
            {
                da = new SqlDataAdapter("select c.*,(select count(*) from food_tbl f where f.Cat_Id=c.Cat_Id) as Dish_Count from cat_tbl c order by c.Cat_Id asc", con);
            }
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        //Retrive category Id wise
        public DataSet select_category_byid(int id)
        {
            da = new SqlDataAdapter("select * from cat_tbl where Cat_Id='" + id + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public void update_category(int id, string name, string desc, string icon, string img)
        {
            cmd = new SqlCommand("update cat_tbl set Cat_Name='" + name + "',Cat_Desc='" + desc + "',Cat_Icon='" + icon + "',Cat_Img='" + img + "' where Cat_Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void delete_category(int id)
        {
            cmd = new SqlCommand("delete from cat_tbl where Cat_Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void insert_food(int cid, string nm, string desc, int prc, int stk, string prep, string ing, string badge, string img, string avail)
        {
            cmd = new SqlCommand("insert into food_tbl(Cat_Id,Food_Name,Food_Desc,Food_Price,Food_Stock,Food_PrepTime,Food_Ingredients,Food_Badge,Food_Img,Food_Available)values('" + cid + "','" + nm + "','" + desc + "','" + prc + "','" + stk + "','" + prep + "','" + ing + "','" + badge + "','" + img + "','" + avail + "')", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet select_foods()
        {
            da = new SqlDataAdapter("select f.*,c.Cat_Name from food_tbl f inner join cat_tbl c on f.Cat_Id=c.Cat_Id order by f.Food_Id asc", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet select_foods_filter(string search, int cid, int maxPrice)
        {
            if (cid > 0 && search != "" && maxPrice > 0)
            {
                da = new SqlDataAdapter("select f.*,c.Cat_Name from food_tbl f inner join cat_tbl c on f.Cat_Id=c.Cat_Id where f.Cat_Id='" + cid + "' AND (f.Food_Name like '%" + search + "%' OR f.Food_Desc like '%" + search + "%') AND f.Food_Price<='" + maxPrice + "' order by f.Food_Id asc", con);
            }
            else if (cid > 0 && search != "")
            {
                da = new SqlDataAdapter("select f.*,c.Cat_Name from food_tbl f inner join cat_tbl c on f.Cat_Id=c.Cat_Id where f.Cat_Id='" + cid + "' AND (f.Food_Name like '%" + search + "%' OR f.Food_Desc like '%" + search + "%') order by f.Food_Id asc", con);
            }
            else if (cid > 0 && maxPrice > 0)
            {
                da = new SqlDataAdapter("select f.*,c.Cat_Name from food_tbl f inner join cat_tbl c on f.Cat_Id=c.Cat_Id where f.Cat_Id='" + cid + "' AND f.Food_Price<='" + maxPrice + "' order by f.Food_Id asc", con);
            }
            else if (search != "" && maxPrice > 0)
            {
                da = new SqlDataAdapter("select f.*,c.Cat_Name from food_tbl f inner join cat_tbl c on f.Cat_Id=c.Cat_Id where (f.Food_Name like '%" + search + "%' OR f.Food_Desc like '%" + search + "%') AND f.Food_Price<='" + maxPrice + "' order by f.Food_Id asc", con);
            }
            else if (cid > 0)
            {
                da = new SqlDataAdapter("select f.*,c.Cat_Name from food_tbl f inner join cat_tbl c on f.Cat_Id=c.Cat_Id where f.Cat_Id='" + cid + "' order by f.Food_Id asc", con);
            }
            else if (search != "")
            {
                da = new SqlDataAdapter("select f.*,c.Cat_Name from food_tbl f inner join cat_tbl c on f.Cat_Id=c.Cat_Id where f.Food_Name like '%" + search + "%' OR f.Food_Desc like '%" + search + "%' order by f.Food_Id asc", con);
            }
            else if (maxPrice > 0)
            {
                da = new SqlDataAdapter("select f.*,c.Cat_Name from food_tbl f inner join cat_tbl c on f.Cat_Id=c.Cat_Id where f.Food_Price<='" + maxPrice + "' order by f.Food_Id asc", con);
            }
            else
            {
                da = new SqlDataAdapter("select f.*,c.Cat_Name from food_tbl f inner join cat_tbl c on f.Cat_Id=c.Cat_Id order by f.Food_Id asc", con);
            }
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet select_popular_foods()
        {
            da = new SqlDataAdapter("select top 6 f.*,c.Cat_Name from food_tbl f inner join cat_tbl c on f.Cat_Id=c.Cat_Id where f.Food_Available='Available' order by f.Food_Id asc", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        //Retrive food Id wise
        public DataSet select_food_byid(int id)
        {
            da = new SqlDataAdapter("select f.*,c.Cat_Name from food_tbl f inner join cat_tbl c on f.Cat_Id=c.Cat_Id where f.Food_Id='" + id + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet select_related_foods(int cid, int excludeId)
        {
            da = new SqlDataAdapter("select top 4 f.*,c.Cat_Name from food_tbl f inner join cat_tbl c on f.Cat_Id=c.Cat_Id where f.Cat_Id='" + cid + "' AND f.Food_Id<>'" + excludeId + "' AND f.Food_Available='Available'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public void update_food(int id, int cid, string nm, string desc, int prc, int stk, string prep, string ing, string badge, string img, string avail)
        {
            cmd = new SqlCommand("update food_tbl set Cat_Id='" + cid + "',Food_Name='" + nm + "',Food_Desc='" + desc + "',Food_Price='" + prc + "',Food_Stock='" + stk + "',Food_PrepTime='" + prep + "',Food_Ingredients='" + ing + "',Food_Badge='" + badge + "',Food_Img='" + img + "',Food_Available='" + avail + "' where Food_Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void update_food_stock(int id, int stk, string avail)
        {
            cmd = new SqlCommand("update food_tbl set Food_Stock='" + stk + "',Food_Available='" + avail + "' where Food_Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void toggle_food_status(int id, string avail)
        {
            cmd = new SqlCommand("update food_tbl set Food_Available='" + avail + "' where Food_Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void reduce_food_stock(int id, int qty)
        {
            da = new SqlDataAdapter("select Food_Stock from food_tbl where Food_Id='" + id + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            if (ds.Tables[0].Rows.Count > 0)
            {
                int stk = Convert.ToInt32(ds.Tables[0].Rows[0][0]);
                stk = stk - qty;
                if (stk <= 0)
                {
                    cmd = new SqlCommand("update food_tbl set Food_Stock='0',Food_Available='Sold Out' where Food_Id='" + id + "'", con);
                    cmd.ExecuteNonQuery();
                }
                else
                {
                    cmd = new SqlCommand("update food_tbl set Food_Stock='" + stk + "' where Food_Id='" + id + "'", con);
                    cmd.ExecuteNonQuery();
                }
            }
        }

        public void delete_food(int id)
        {
            cmd = new SqlCommand("delete from food_tbl where Food_Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        //-----------------------------------------------
        //User Start (Cart & Orders)
        //-----------------------------------------------

        public void addtocart(int uid, int fid, int qty)
        {
            da = new SqlDataAdapter("select * from cart_tbl where User_Id='" + uid + "' AND Food_Id='" + fid + "'", con);
            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count > 0)
            {
                int oldQty = Convert.ToInt32(ds.Tables[0].Rows[0]["Cart_Qty"]);
                int newQty = oldQty + qty;
                int cartId = Convert.ToInt32(ds.Tables[0].Rows[0]["Cart_Id"]);
                cmd = new SqlCommand("update cart_tbl set Cart_Qty='" + newQty + "' where Cart_Id='" + cartId + "'", con);
                cmd.ExecuteNonQuery();
            }
            else
            {
                cmd = new SqlCommand("insert into cart_tbl(User_Id,Food_Id,Cart_Qty)values('" + uid + "','" + fid + "','" + qty + "')", con);
                cmd.ExecuteNonQuery();
            }
        }

        public DataSet select_cart(int uid)
        {
            da = new SqlDataAdapter("select c.Cart_Id,c.User_Id,c.Food_Id,c.Cart_Qty,f.Food_Name,f.Food_Img,f.Food_Price,f.Food_Stock,f.Food_Available,cat.Cat_Name from cart_tbl c inner join food_tbl f on c.Food_Id=f.Food_Id inner join cat_tbl cat on f.Cat_Id=cat.Cat_Id where c.User_Id='" + uid + "' order by c.Cart_Id desc", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public void update_cart_qty(int cartId, int qty)
        {
            cmd = new SqlCommand("update cart_tbl set Cart_Qty='" + qty + "' where Cart_Id='" + cartId + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void delete_cart_item(int cartId)
        {
            cmd = new SqlCommand("delete from cart_tbl where Cart_Id='" + cartId + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void clear_cart(int uid)
        {
            cmd = new SqlCommand("delete from cart_tbl where User_Id='" + uid + "'", con);
            cmd.ExecuteNonQuery();
        }

        public int get_cart_count(int uid)
        {
            cmd = new SqlCommand("select isnull(sum(Cart_Qty),0) from cart_tbl where User_Id='" + uid + "'", con);
            int cnt = Convert.ToInt32(cmd.ExecuteScalar());
            return cnt;
        }

        //-----------------------------------------------
        //Orders & Staff Start
        //-----------------------------------------------

        public int get_next_order_number()
        {
            cmd = new SqlCommand("select isnull(max(Order_Id),0) from order_tbl", con);
            int maxId = Convert.ToInt32(cmd.ExecuteScalar());
            return maxId + 1;
        }

        public int insert_order(string orderNo, string tokenNo, int uid, string cname, string cemail, string cphone, string cstid, string pdate, string pslot, string pmode, string notes, decimal sub, decimal tax, decimal total, string status)
        {
            cmd = new SqlCommand("insert into order_tbl(Order_No,Token_No,User_Id,Cust_Name,Cust_Email,Cust_Phone,Cust_StudentId,Pickup_Date,Pickup_Slot,Payment_Mode,Special_Notes,Subtotal,Tax,Total_Amount,Order_Status)values('" + orderNo + "','" + tokenNo + "','" + uid + "','" + cname + "','" + cemail + "','" + cphone + "','" + cstid + "','" + pdate + "','" + pslot + "','" + pmode + "','" + notes + "','" + sub + "','" + tax + "','" + total + "','" + status + "'); select SCOPE_IDENTITY();", con);
            int newOrderId = Convert.ToInt32(cmd.ExecuteScalar());
            return newOrderId;
        }

        public void insert_order_item(int oid, int fid, string fname, string fimg, decimal fprice, int qty, decimal ltotal)
        {
            cmd = new SqlCommand("insert into order_item_tbl(Order_Id,Food_Id,Food_Name,Food_Img,Food_Price,Qty,Line_Total)values('" + oid + "','" + fid + "','" + fname + "','" + fimg + "','" + fprice + "','" + qty + "','" + ltotal + "')", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet select_orders(string search, string status)
        {
            if (status == "Active")
            {
                da = new SqlDataAdapter("select o.*,(select isnull(sum(i.Qty),0) from order_item_tbl i where i.Order_Id=o.Order_Id) as Total_Items from order_tbl o where o.Order_Status in ('Pending','Accepted','Preparing','Ready for Pickup') order by o.Order_Id desc", con);
            }
            else if (search != "" && status != "All" && status != "")
            {
                da = new SqlDataAdapter("select o.*,(select isnull(sum(i.Qty),0) from order_item_tbl i where i.Order_Id=o.Order_Id) as Total_Items from order_tbl o where (o.Order_No like '%" + search + "%' OR o.Token_No like '%" + search + "%' OR o.Cust_Name like '%" + search + "%') AND o.Order_Status='" + status + "' order by o.Order_Id desc", con);
            }
            else if (search != "")
            {
                da = new SqlDataAdapter("select o.*,(select isnull(sum(i.Qty),0) from order_item_tbl i where i.Order_Id=o.Order_Id) as Total_Items from order_tbl o where o.Order_No like '%" + search + "%' OR o.Token_No like '%" + search + "%' OR o.Cust_Name like '%" + search + "%' order by o.Order_Id desc", con);
            }
            else if (status != "All" && status != "")
            {
                da = new SqlDataAdapter("select o.*,(select isnull(sum(i.Qty),0) from order_item_tbl i where i.Order_Id=o.Order_Id) as Total_Items from order_tbl o where o.Order_Status='" + status + "' order by o.Order_Id desc", con);
            }
            else
            {
                da = new SqlDataAdapter("select o.*,(select isnull(sum(i.Qty),0) from order_item_tbl i where i.Order_Id=o.Order_Id) as Total_Items from order_tbl o order by o.Order_Id desc", con);
            }
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet select_orders_by_user(int uid, string filter)
        {
            if (filter == "active")
            {
                da = new SqlDataAdapter("select o.*,(select isnull(sum(i.Qty),0) from order_item_tbl i where i.Order_Id=o.Order_Id) as Total_Items from order_tbl o where o.User_Id='" + uid + "' AND o.Order_Status in ('Pending','Accepted','Preparing','Ready for Pickup') order by o.Order_Id desc", con);
            }
            else if (filter == "completed")
            {
                da = new SqlDataAdapter("select o.*,(select isnull(sum(i.Qty),0) from order_item_tbl i where i.Order_Id=o.Order_Id) as Total_Items from order_tbl o where o.User_Id='" + uid + "' AND o.Order_Status in ('Completed','Cancelled') order by o.Order_Id desc", con);
            }
            else
            {
                da = new SqlDataAdapter("select o.*,(select isnull(sum(i.Qty),0) from order_item_tbl i where i.Order_Id=o.Order_Id) as Total_Items from order_tbl o where o.User_Id='" + uid + "' order by o.Order_Id desc", con);
            }
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet select_order_byid(int oid)
        {
            da = new SqlDataAdapter("select * from order_tbl where Order_Id='" + oid + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet select_order_by_token(string token)
        {
            da = new SqlDataAdapter("select * from order_tbl where Token_No='" + token + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet select_order_items(int oid)
        {
            da = new SqlDataAdapter("select * from order_item_tbl where Order_Id='" + oid + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public void update_order_status(int oid, string status)
        {
            cmd = new SqlCommand("update order_tbl set Order_Status='" + status + "' where Order_Id='" + oid + "'", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet select_sales_by_item()
        {
            da = new SqlDataAdapter("select i.Food_Name,sum(i.Qty) as Total_Qty,sum(i.Line_Total) as Total_Revenue from order_item_tbl i inner join order_tbl o on i.Order_Id=o.Order_Id where o.Order_Status<>'Cancelled' group by i.Food_Name order by Total_Revenue desc", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }
    }
}
