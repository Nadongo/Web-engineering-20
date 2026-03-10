class FavoritesController < ApplicationController

  def create
    # Create the favorite
    current_user.favorites.create(blog_id: params[:blog_id])
    
    # Find the specific blog so we can update its star
    @blog = Blog.find(params[:blog_id])

  end

  def destroy
    # Find the favorite and the blog it belongs to
    favorite = current_user.favorites.find_by(id: params[:id])
    @blog = favorite.blog
    
    # Destroy the favorite
    favorite.destroy
    
  end

end