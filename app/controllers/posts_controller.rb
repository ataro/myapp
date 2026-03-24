class PostsController < ApplicationController
  before_action :set_post, only: %i[ show edit update destroy ]
  ## before_action :authenticate_user!, except: [:index, :show]
  # except: [:index] を削除して、indexもログイン必須にする
  before_action :authenticate_user!

  # GET /posts or /posts.json
  ## def index
  ##  @posts = Post.all
  ## end

  def index
    # 修正前：@posts = Post.all
    # 修正後：ログインしているユーザー(current_user)の投稿だけに絞り込む
    if user_signed_in?
      @posts = current_user.posts.all
    else
      @posts = [] # ログインしていない場合は何も表示しない（またはログイン画面へ飛ばす）
    end
  end

  # GET /posts/1 or /posts/1.json
  def show
  end

  # GET /posts/new
  def new
    @post = Post.new
  end

  # GET /posts/1/edit
  def edit
  end

  # POST /posts or /posts.json
  ##　def create
  ##　　@post = Post.new(post_params)
  ##   respond_to do |format|
  ##     if @post.save
  ##      format.html { redirect_to @post, notice: "Post was successfully created." }
  ##       format.json { render :show, status: :created, location: @post }
  ##     else
  ##       format.html { render :new, status: :unprocessable_entity }
  ##       format.json { render json: @post.errors, status: :unprocessable_entity }
  ##     end
  ##   end
  ## end

  def create
    # @post = Post.new(post_params) ではなく、
    # 「ログイン中のユーザー(current_user)の投稿」として新しく作る
    @post = current_user.posts.build(post_params)
    if @post.save
      redirect_to @post, notice: "投稿を作成しました。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /posts/1 or /posts/1.json
  def update
    respond_to do |format|
      if @post.update(post_params)
        format.html { redirect_to @post, notice: "投稿を更新しました。", status: :see_other }
        format.json { render :show, status: :ok, location: @post }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @post.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /posts/1 or /posts/1.json
  def destroy
    @post.destroy!
    respond_to do |format|
      format.html { redirect_to posts_path, notice: "投稿を削除しました。", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_post
      @post = Post.find(params[:id])
      ## @post = Post.find(params.expect(:id))
    end
    # Only allow a list of trusted parameters through.
    def post_params
    # :image を末尾に追加
      params.expect(post: [ :title, :body, :image ])
    end
end
