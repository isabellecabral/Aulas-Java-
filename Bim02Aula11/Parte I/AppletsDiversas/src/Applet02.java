/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */

import java.applet.Applet;
import java.awt.Graphics;

/**
 *
 * @author MauricioAsenjo
 */
public class Applet02 extends Applet {

    int x=5;
    /**
     * Initialization method that will be called after the applet is loaded into
     * the browser.
     */
    
    public void init()
    {
        //--x;
    }
    
    public void start() {
        //++x;
    }
    // TODO overwrite start(), stop() and destroy() methods
    
    public void paint(Graphics g)
    {
        for (int i=1, l=10; i<11; ++i, l+=10)
            g.drawString(x+" * "+i+" = "+x*i,10,l);
    }
}
