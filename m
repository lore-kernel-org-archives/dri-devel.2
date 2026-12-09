Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5468E606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 22:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=45TVfYUB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD73D112704;
	Wed,  9 Dec 2026 22:01:02 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C6DCA10ECA6
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 22:00:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
 Reply-To:Content-ID:Content-Description;
 bh=k5es15/wJlwIxMDHcF26gtqbJnd9yMWkl04XIYrywg8=; t=1796853655; x=1798063255; 
 b=45TVfYUBY5RZxvIYyVixKzHBAzDLYSw5qlw60ogezh+L2p5+LKngDXEDqfC3pNSoTcaGyOkksOX
 pIzS6ipwT/9Xh98FE4/JcmMVnk/mKWc3F71i0mdemNUnXxw5xqpDedFGTaWXfmLGhImGp5znO+c04
 uXQqRX+ThVtswS3bqtmyYwU9FvXMRO3XyWLIKRnaSSnkDLDJQuVYM5UOULzJPc9YJmNIC7QAsI6T+
 h+rMVC9vx3xZUdrykY87KdRDRlSDxMr2pqG+uTZAO8S2CWdzsBHbIakS2kcHRN/4dDUjwNw7lvCAM
 A3c3SJIxiKI49BGUm3iixrpBAQB5alohu5cA==;
Date: Wed, 9 Dec 2026 23:00:35 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Antoni Pokusinski <apokusinski01@gmail.com>
Cc: vigneshr@ti.com, andi.shyti@kernel.org, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, aaro.koskinen@iki.fi,
 khilman@baylibre.com, rogerq@kernel.org, tony@atomide.com,
 jmkrzyszt@gmail.com, sumit.semwal@linaro.org, christian.koenig@amd.com,
 phasta@kernel.org, linux-omap@vger.kernel.org, linux-i2c@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linaro-mm-sig@lists.linaro.org
Subject: Re: [PATCH v4 0/3] i2c: omap: add support for DMA
Message-ID: <20261209230035.432d7ade@kemnade.info>
In-Reply-To: <20261125184750.57866-1-apokusinski01@gmail.com>
References: <20261125184750.57866-1-apokusinski01@gmail.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 19:47:45 +0100
Antoni Pokusinski <apokusinski01@gmail.com> wrote:

> Hello,
> This patchset introduces support for the TX & RX DMA transfers in the
> am335x/omap I2C controller. I tested this implementation on AM335x 
> (Beaglebone Black) and things seem to work fine.
> 
This creates no havoc on OMAP4/3 in PIO mode.
so:

Tested-by: Andreas Kemnade <andreas@kemnade.info> # OMAP3/4

> Kind regards,
> Antoni Pokusinski
> ---
> Changes since v3:
> Some minor changes to fix the issues reported by sashiko:
> * resize_fifo: changed type of the `size` argument from u8 to u16
> * xfer_msg: fixed style of the REVISIT comment
> * xfer_msg: implemented fallback to PIO if DMA transfer setup fails
> * xfer_msg: disable the DMA request as the first step of the cleanup
>             (instead of the last step)
> * probe: introduced intermediate `dma` variable
> * probe: all DMA init errors except EPROBE_DEFER are now treated the
>          same way: dev_warn() + fallback to PIO
> 
> Changes since v2:
> * dropped patch "i2c: omap: remove unused is_rdr and is_xdr function arguments"
> * added `omap_i2c_disable/enable_pio_irqs()` helper functions
> * probe: added `if (omap->dma)` before the DMA free
> * xfer_data: signal DMA completion in the case of NACK interrupt
> * complete_cmd: signal DMA completion in the case of bus error (e.g. AL)
> * xfer_msg: removed incorrect checks `if (!omap->cmd_err)`
> * xfer_msg: added handling of DMA/IRQ cleanup in the `b_hw && stop` path
> 
> Changes since v1:
> * new patch "i2c: omap: remove unused is_rdr and is_xdr ..."
> * probe: added `goto err_dma_free` instead of `return`
>          in the case of failed `i2c_add_numbered_adapter()`
> * changes in XRDY/RRDY, XDR/RDR interrupts management:
>   - init: do not enable the above-mentioned intrerupts
>   - xfer_msg: enable the interrupts before any non-DMA transfer
>   - xfer_msg: disable the interrupts after any non-DMA transfer
> * xfer_msg: added checks on `omap->cmd_err` to catch
>             NACK or AL error occured during DMA transfers
> * general: moved scheme-related macros to the top of the file
> 
> 
> Antoni Pokusinski (3):
>   dt-bindings: i2c: ti,omap4-i2c: Add DMA properties
>   ARM: dts: am33xx-l4: Add missing DMAs for I2C controllers
>   i2c: omap: add DMA support
> 
>  .../devicetree/bindings/i2c/ti,omap4-i2c.yaml |  12 +
>  arch/arm/boot/dts/ti/omap/am33xx-l4.dtsi      |   4 +
>  drivers/i2c/busses/i2c-omap.c                 | 377 ++++++++++++++++--
>  3 files changed, 370 insertions(+), 23 deletions(-)
> 

