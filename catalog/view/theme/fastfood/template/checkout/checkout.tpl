<?php echo $header; ?>
<div class="container">
  <ul class="breadcrumb">
    <?php foreach ($breadcrumbs as $breadcrumb) { ?>
    <li><a href="<?php echo $breadcrumb['href']; ?>"><?php echo $breadcrumb['text']; ?></a></li>
    <?php } ?>
  </ul>
  <?php if ($error_warning) { ?>
  <div class="alert alert-danger"><i class="fa fa-exclamation-circle"></i> <?php echo $error_warning; ?>
    <button type="button" class="close" data-dismiss="alert">&times;</button>
  </div>
  <?php } ?>
  <div class="row"><?php echo $column_left; ?>
    <?php if ($column_left && $column_right) { ?>
    <?php $class = 'col-sm-6'; ?>
    <?php } elseif ($column_left || $column_right) { ?>
    <?php $class = 'col-sm-9'; ?>
    <?php } else { ?>
    <?php $class = 'col-sm-12'; ?>
    <?php } ?>
    <div id="content" class="<?php echo $class; ?>"><?php echo $content_top; ?>
      <h1><?php echo $heading_title; ?></h1>

      <?php if (!$logged && $account != 'guest') { ?>
      <?php /*remove next row if user is logged in*/?>
      <?php } ?>
<style>
#checkout-wrapper label, #checkout-wrapper .form-group {
    margin-bottom: 0;
}
.shipping_details {
    display: none;
}
input:checked ~ .shipping_details {
    display: block;
}
</style>
    <div  id="checkout-wrapper">
      <div class="row">
        <div class="col-sm-4"><?php /*payment/private and shipping details*/?>
          <div class="panel-body">
            <fieldset id="account">
              <legend>Ваша особиста інформація</legend>
              <div class="form-group required">
                <label class="control-label" for="input-payment-firstname">Ім`я</label>
                <input id="input-checkout-firstname" name="firstname" <?php echo $logged ? 'value="' . $customer['name'] . '" disabled' : 'value=""'; ?> placeholder="Ім`я та Прізвище" id="input-firstname" class="form-control" type="text">
              </div>
                <!--               <div class="form-group required">
                <label class="control-label" for="input-payment-lastname">Прізвище</label>
                <input name="lastname" value="" placeholder="Прізвище" id="input-payment-lastname" class="form-control" type="text">
              </div> -->
              <div class="form-group required">
                <label class="control-label" for="input-payment-email">E-Mail</label>
                <input id="input-checkout-email" name="email" <?php echo $logged ? 'value="' . $customer['email'] . '" disabled' : 'value=""'; ?> placeholder="E-Mail" id="input-payment-email" class="form-control" type="text">
              </div>
              <div class="form-group required">
                <label class="control-label" for="input-payment-telephone">Телефон</label>
                <input id="input-checkout-telephone" name="telephone" <?php echo $logged ? 'value="' . $customer['telephone'] . '" disabled' : 'value=""'; ?> placeholder="Телефон" id="input-payment-telephone" class="form-control" type="text">
              </div>
            </fieldset>
          </div>
        </div>
        <div class="col-sm-4"><?php /*shipping method*/?>
          <div class="" id="collapse-shipping-method">
            <div class="panel-body">
              <legend>Спосіб доставки</legend>
              <p>Будь-ласка вкажіть спосіб доставки, який Ви обрали для цього замовлення.</p>
              <!-- <p><strong>Наземна пошта</strong></p> -->
              <div class="radio">
                <label>
                  <input name="shipping_method" value="newpost" type="radio">
                  Нова Пошта
                  <div class="shipping_details form-group required">
                    <input id="input-checkout-newpost-address" name="shipping_address" value="" placeholder="Ваша адреса або № відділення" class="form-control" type="text">
                  </div>
                </label>
              </div>
              <div class="radio">
                <label>
                  <input name="shipping_method" value="courier" type="radio">
                  Кур'єром (у межах м.Львова)
                  <div class="shipping_details form-group required">
                    <input id="input-checkout-courier-address" name="shipping_address" value="" placeholder="Ваша адреса" class="form-control" type="text">
                    <small><span style="color: #F00;font-weight: bold;">*</span>при замовленні на суму від 500грн безкоштовно</small>
                  </div>
                </label>
              </div>
              <div class="radio">
                <label>
                  <input name="shipping_method" value="free.free" checked="checked" type="radio">
                  Отримати зі складу у Львові
                </label>
              </div>

            </div>
          </div>
        </div>
        <div class="col-sm-4"><?php /*payment method*/?>
          <div class="" id="collapse-payment-method">
            <div class="panel-body">
              <legend>Спосіб оплати</legend>
              <p>Будь-ласка вкажіть спосіб оплати, який Ви обрали для цього замовлення.</p>
              <div class="radio">
                <label>
                  <input name="payment_method" value="cod" checked="checked" type="radio">
                  Готівкою при отриманні
                </label>
              </div>
              <div class="radio">
                <label>
                  <input name="payment_method" value="privat" type="radio">
                  Оплата на картковий рахунок Приватбанку
                </label>
              </div>
              
            </div>
          </div>
        </div>
      </div>
      <div class="row">
        <div class="col-sm-4">
          <div class="panel-body">
            <p><strong>Додати коментарі до замовлення</strong></p>
              <p>
                <textarea name="comment" rows="8" class="form-control"></textarea>
              </p>
          </div>
        </div>
        <div class="col-sm-8"><?php /*confirm checkout*/?>
          <div class="" id="collapse-checkout-confirm">
            <div class="panel-body">

              <div class="table-responsive">
                <table class="table table-bordered table-hover">
                  <thead>
                    <tr>
                      <td class="text-left"><?php echo $column_name; ?></td>
                      <td class="text-left"><?php echo $column_model; ?></td>
                      <td class="text-right"><?php echo $column_quantity; ?></td>
                      <td class="text-right"><?php echo $column_price; ?></td>
                      <td class="text-right"><?php echo $column_total; ?></td>
                    </tr>
                  </thead>
                  <tbody>
                    <?php foreach ($products as $product) { ?>
                    <tr>
                      <td class="text-left"><a href="<?php echo $product['href']; ?>"><?php echo $product['name']; ?></a>
                        <?php foreach ($product['option'] as $option) { ?>
                        <br />
                        &nbsp;<small> - <?php echo $option['name']; ?>: <?php echo $option['value']; ?></small>
                        <?php } ?>
                        <?php if($product['recurring']) { ?>
                        <br />
                        <span class="label label-info"><?php echo $text_recurring_item; ?></span> <small><?php echo $product['recurring']; ?></small>
                        <?php } ?></td>
                      <td class="text-left"><?php echo $product['model']; ?></td>
                      <td class="text-right"><?php echo $product['quantity']; ?></td>
                      <td class="text-right"><?php echo $product['price']; ?></td>
                      <td class="text-right"><?php echo $product['total']; ?></td>
                    </tr>
                    <?php } ?>
                    <?php foreach ($vouchers as $voucher) { ?>
                    <tr>
                      <td class="text-left"><?php echo $voucher['description']; ?></td>
                      <td class="text-left"></td>
                      <td class="text-right">1</td>
                      <td class="text-right"><?php echo $voucher['amount']; ?></td>
                      <td class="text-right"><?php echo $voucher['amount']; ?></td>
                    </tr>
                    <?php } ?>
                  </tbody>
                  <tfoot>
                    <?php foreach ($totals as $total) { ?>
                    <tr>
                      <td colspan="4" class="text-right"><strong><?php echo $total['title']; ?>:</strong></td>
                      <td class="text-right"><?php echo $total['text']; ?></td>
                    </tr>
                    <?php } ?>
                  </tfoot>
                </table>
              </div>
              <?php //echo $payment; ?>

              <?php if ($text_agree) { ?>
             					<div class="buttons clearfix">
					  <div class="pull-right"><?php echo $text_agree; ?>
					    <?php if ($agree) { ?>
					    <input type="checkbox" name="agree" value="1" checked="checked" />
					    <?php } else { ?>
					    <input type="checkbox" name="agree" value="1" />
					    <?php } ?>
					    &nbsp;
					  </div>
					</div>
					<?php } else { ?>
					<div class="buttons">
					  <div class="pull-right">
					    <input type="button" value="<?php echo $button_continue; ?>" id="button-payment-method" data-loading-text="<?php if (isset($text_loading)) echo $text_loading;else echo 'loading ...' ?>" class="btn btn-primary" />
					  </div>
					</div>
					<?php } ?>
					
					<div class="payment clearfix">
					    <?php if ($payment) echo $payment; else {?>
					    <input type="button" class="btn btn-primary" data-loading-text="<?php if (isset($text_loading)) echo $text_loading;else echo 'loading ...' ?>" id="button-register" value="<?php echo $heading_title;?>">
					    <?php }?></div>

            </div>
          </div>
        </div>
      </div>
    </div>
    </div>
  </div>
</div>
<script type="text/javascript"><!--

var EmailCheckoutForm = function() {
    this.selectors = {
        buttonConfirm: '#button-confirm',
        data: '#account :input, #checkout-wrapper input[type=\'radio\']:checked, #checkout-wrapper input[type=\'radio\']:checked ~ .shipping_details > input, #checkout-wrapper textarea, #checkout-wrapper input[name=\'agree\']:checked'
    };

    this.elements = {};

    var that = this;
    this.listeners = {
        confirm: function() {
            $.ajax({
                url: 'index.php?route=module/quickcheckout/save',
                type: 'post',
                data: $(that.selectors['data']),
                dataType: 'json',
                beforeSend: function() {
                    that.getElement('buttonConfirm').button('loading');
                },  
                complete: function() {
                    that.getElement('buttonConfirm').button('reset');
                },              
                success: function(json) {
                    console.log(json)
                    $('.alert, .text-danger').remove();
                    $('.form-group').removeClass('has-error');
                    
                    if (json['redirect']) {
                        location = json['redirect'];
                    } else if (json['error']) {
                        if (json['error']['warning']) {
                            $('#checkout-wrapper').prepend('<div class="alert alert-warning">' + json['error']['warning'] + '<button type="button" class="close" data-dismiss="alert">&times;</button></div>');
                        }

                        for (i in json['error']) {
                            var element = $('#input-checkout-' + i.replace('_', '-'));
                            $(element).parent().addClass('has-error');
                            if ($(element).parent().hasClass('input-group')) {
                                $(element).parent().after('<div class="text-danger">' + json['error'][i] + '</div>');
                            } else {
                                $(element).after('<div class="text-danger">' + json['error'][i] + '</div>');
                            }
                        }
                   
                        // Highlight any found errors
                        // $('input[name=\'email\']').parent().addClass('has-error');  
                        // $('input[name=\'password\']').parent().addClass('has-error');      
                   }
                },
                error: function(xhr, ajaxOptions, thrownError) {
                    alert(thrownError + "\r\n" + xhr.statusText + "\r\n" + xhr.responseText);
                }
            }); 
        }
    }

    this.mapping = {
        confirm: ['click', this.selectors.buttonConfirm, this.listeners.confirm],
    }

    $.each(this.mapping, function(index, value) {
        $(document).on.apply($(document), value);
    });
}
// Warning: getElement function make cache for selected elements
EmailCheckoutForm.prototype.getElement = function(name) {
    if (this.elements[name] == undefined) {
        this.elements[name] = $(this.selectors[name]);
    }

    return this.elements[name];
};

$(document).ready(function() {

     ecf = new EmailCheckoutForm();
    // $(document).on('change', 'input[name=\'shipping_method\']', function() {

    // });
    // $.ajax({
    //     url: 'index.php?route=checkout/login',
    //     dataType: 'html',
    //     success: function(html) {
    //         //Listener for Register account radio input.
    //         $(document).on('change', 'input[name=\'account\']', function() {
    //             $.ajax({
    //                 url: 'index.php?route=checkout/<?php if ($logged): ?>payment_address'<?php else: ?>' + $('input[name=\'account\']:checked').val()<?php endif; ?>,
    //                 dataType: 'html',
    //                 beforeSend: function() {
    //                     $('#button-account').button('loading');
    //                 },
    //                 complete: function() {
    //                     $('#button-account').button('reset');
    //                 },
    //                 success: function(html) {
    //                     $('.alert, .text-danger').remove();
    //                     $('#collapse-payment-address .panel-body').html(html);
    //                     $('#button-guest, #button-register').hide();

    //                     $.ajax({
    //                         url: 'index.php?route=checkout/shipping_method',
    //                         dataType: 'html',
    //                         success: function(html) {
    //                             // Add the shipping address
    //                             $.ajax({
    //                                 url: 'index.php?route=checkout/guest_shipping',
    //                                 dataType: 'html',
    //                                 success: function(html) {
    //                                     $('#collapse-shipping-address .panel-body').html(html);
    //                                 },
    //                                 error: function(xhr, ajaxOptions, thrownError) {
    //                                     alert(thrownError + "\r\n" + xhr.statusText + "\r\n" + xhr.responseText);
    //                                 }
    //                             });
                               
    //                             $('#collapse-shipping-method .panel-body').html(html);
    //                         },
    //                         error: function(xhr, ajaxOptions, thrownError) {
    //                             alert(thrownError + "\r\n" + xhr.statusText + "\r\n" + xhr.responseText);
    //                         }
    //                     });
    //                 },
    //                 error: function(xhr, ajaxOptions, thrownError) {
    //                     alert(thrownError + "\r\n" + xhr.statusText + "\r\n" + xhr.responseText);
    //                 }
    //             }); 
    //         });

    //         $(document).on('change', 'input[name=\'shipping_address\']', function() {
    //             $('#collapse-shipping-address').toggle(!$(this).prop("checked"));
    //         });

    //         $('#collapse-checkout-option .panel-body').html(html);
    //         $('#button-account').hide();
    //         $('input[name=\'account\']').trigger('change');
            

    //     },
    //     error: function(xhr, ajaxOptions, thrownError) {
    //         alert(thrownError + "\r\n" + xhr.statusText + "\r\n" + xhr.responseText);
    //     }
    // });
});



//--></script>
<?php echo $footer; ?>