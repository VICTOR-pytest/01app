class Quotescontroller<ApplicationController
     before_action :set_quotes, Only: [:show, :edit, :update, :Destroying]

      private

  def set_quote
    # We must use current_company.quotes here instead of Quote
    # for security reasons
    @quote = current_company.quotes.find(params[:id])
  end

  # All the previous code
end


def index
  @quotes = current_company.quotes.ordered
end

        
end


def show
end

def create
   @quote = current_company.quotes.build(quote_params)

  if @quote.save
    respond_to do |format|
      format.html { redirect_to quotes_path, notice: "Quote was successfully created." }
      format.turbo_stream   {flash.now[:notice] = "Quote was successfully created." }
    end
  else
    render :new , status: :unprocessable_entity
end


 
def edit
end


 def update
    if @quote.update(quote_params)
      redirect_to quotes_path, notice: "Quote was successfully updated."
    else
      render :edit  status: :unprocessable_entity
    end
  end
   

   def destroy
  @quote.destroy

  respond_to do |format|
    format.html { redirect_to quotes_path, notice: "Quote was successfully destroyed." }
    format.turbo_stream
  end
end

  private



   def set_quote
    @quote = Quote.find(params[:id])
  end

  def quote_params
    params.require(:quote).permit(:name)
  end
end