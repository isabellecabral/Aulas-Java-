/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

import java.applet.Applet;
import java.awt.*;
import java.awt.event.*;

/**
 *
 * @author MauricioAsenjo
 */
public class Applet03 extends Applet implements ActionListener
{
    private TextField TF;
    private Button    B;
    private List      L;
 
    public void init() {
        TF= new TextField(10);
        B= new Button("OK");
        L= new List(10);
        add(TF);
        add(B);
        add(L);
        B.addActionListener(this);
    }

    public void actionPerformed(ActionEvent e)
    {
        int x=Integer.parseInt(TF.getText());

        for (int i=1, l=10; i<11; ++i, l+=10)
            L.add(x+" * "+i+" = "+x*i);
    }
}
