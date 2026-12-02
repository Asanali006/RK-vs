package kz.rescuehub;
import com.formdev.flatlaf.FlatLightLaf;
import kz.rescuehub.view.MainFrame;
import javax.swing.*;
public class Main { public static void main(String[] args) { SwingUtilities.invokeLater(() -> { FlatLightLaf.setup(); new MainFrame().setVisible(true); }); } }
