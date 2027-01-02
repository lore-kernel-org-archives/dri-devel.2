Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD8B606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vinculumcloud.com header.i=@vinculumcloud.com header.a=rsa-sha256 header.s=fm3 header.b=Z+D0PkgW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=CKAL8gmO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C4AD910EB1B;
	Sat,  2 Jan 2027 10:50:55 +0000 (UTC)
X-Greylist: delayed 367 seconds by postgrey-1.36 at gabe;
 Sat, 02 Jan 2027 06:51:15 UTC
Received: from fhigh-a7-smtp.messagingengine.com
 (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F7BE10E04B
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 06:51:15 +0000 (UTC)
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 249D41400268
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 01:45:07 -0500 (EST)
Received: from phl-imap-06 ([10.202.2.83])
 by phl-compute-06.internal (MEProxy); Sat, 02 Jan 2027 01:45:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 vinculumcloud.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:from:from:in-reply-to
 :in-reply-to:message-id:mime-version:references:reply-to:subject
 :subject:to:to; s=fm3; t=1798872307; x=1798958707; bh=BpcRcUBfF0
 iCl1yEkCfH6Ew26eT3Ek319vgKNP0idpM=; b=Z+D0PkgWaC6gOEwq539k1BJo64
 nAboo0TBIHTfd/xoalwNK+EfL2rXMVswmPx3e+cBDsKvLIpwcn66PIMcBe+rKa2A
 xhYZV+e4LZsWATdK+kltWOaLJBuR8aLiAqCMJ955Zm8J+o6eovc5r4tvfW59Lezg
 zhZXURH+nJ7jYaijehG1fQTKWqLoQEJeAmAFRr9pFoifHQQi0BsG1hWBDHhj5fNb
 oGHtNqqc9o+YogGTvIBQ8iwz0w5c62K6Wh/tgANTerGaFYG5h2ZTpNOMLPvz4a24
 L6sZ4BjqsxFZNvhTsC6fiNhmLbkiP7FTrWSp4GQdHPbSL2L+cW0kXo0VJAew==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798872307; x=
 1798958707; bh=BpcRcUBfF0iCl1yEkCfH6Ew26eT3Ek319vgKNP0idpM=; b=C
 KAL8gmO13RR2wI37CB8n2gmYVqG7iXuBjRNU1mMdgU+cldNiOXKERMrrhVhVf+t7
 C7ylzrjNM7tqO8WalSDxKojGfzxr4J+r/hhYF7WjzsPNF1pOUJX6Hg0sHEI/l6Ll
 btMZTW5zsdwShaYAvGlnaGV9i2Hacv4YY/qdl8NO8IslfvOs5etIrnUBAj4dpfqP
 0/9bBkaMW6GrlQIEnOAWNuUGfcIHySF+QlVS11JnfcyRfuthl0tg2+2VoQd806af
 3mNangW2v5S9HN55PV2SOkhqdB3ur5+GUz+eYmkYLs6FTxH4kSJ2bj061P5xL4zf
 3o7WYzEl6sKDUp9eCchcQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=vinculumcloud.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798872307; d=vinculumcloud.com;
 mf=PGFyZGVudHN5bmFwc2VAdmluY3VsdW1jbG91ZC5jb20+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm3:rsa-sha256:lFGuTatSYiLoNYwkQpkeX1m6Tni6vfQKhYF6uMPoH44X4N0
 qM5SVxWGx8osg7hsFlq2esE8C3RzxHweldA4XMucAxt1K856J3eBcIgeZNQbmaMf
 OjxolFzO/RUW8i/UdXhI1MaIvyyLo/zzhBqfyojOld3hosIF9QkSGWCJhPGLwfuD
 DIYDZe8HY74uBeK3tduUx8gpSRQJUYnsB2d4wKE5tMnsQ1sM+yE65S3KsnWL47JM
 b2vSPr5IM2KY0HA9LeaDRyLmhWaLpHnqXNqx0cgxqusHeJKlW+diHiosG+ZGD/X8
 yYWPfTRuB/Nm9fqMeCw/sKTTYyT6Nkdl0hMWVVw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:4jrJJ31DNxOyPt6VMcXr5wVcOy6Ii0iklGGZ3jxPwEo=:a3hpomfCK0wmWvDXGutorXEBXzKXxGTmhaSS9zvSOo8=;
X-ME-Sender: <xms:8pw4a0kriAouaPEjyIiWd5U8ojJwvdTDUbJ4-BLofFURvwx2WtJD7w>
 <xme:8pw4a-rXuOMIniEPXHXxT6aqve96VvGLE-1CC_PA0o3Uam4V5txxTE_mSg1ioJAyB
 RicspdBfY2QKOVySUalYpYO5GSLmlneq8YxUu5j4_fsyziIsCS5jFE>
X-ME-Proxy-Cause: dmFkZTEBq87C6m6ztmUcw5s97AyKO+ip3lfiGLRYheUyTe9HPnvDNXMWSgCZ35ZC4nNz6l
 hDMg3ofX1747TeB92czNi5hCnO4Qcl93cfAoFrVIzVjhkfvZIiAhBbuXQTgriWxHP2KaIp
 D09Fuk3Luezski4q6ccaZvUCPqs6m76+Gs54YjGuQnpvAP9YnYdKVweLnYxmHbQ1tkXHji
 Q+8lGdUZaIk5RjGHryGjJ2YnvXabk+1wrU7z13IuQsvKq+ULtSZHOBoovza6KboBFMjlU1
 bKa23TmsTz4+j1GcENpo7Cpr6IM3fNlkt8LfQnch+AFecata7GzDJk1DQzMc/LwwRYgmN2
 OGRK1jxzPSsnpfqOsKl3jDfwUNQU9rfn1T58jF611ZL5bQqzG+ByYq0FDAVioPXXXNhPt3
 ivqbS+ZlZi3ckomORu+Kfwl3QFZwn1gtD4Bdo7ew6n8WJnkS5jlNMQyiV8hzpfoIRtj6uo
 nex13UUiVymVVwVEDRpxlJE0LADI1yzqLyBScpKmonY0ya3oy79Wdyu5WqBt0i0iMO5tsi
 3DBzkCpvATEZPHif9+y+0tFubfD0cNF+zWQGpYv3K3cYCFwZ1/I8hFaP998aSuCTgtMkr2
 beM1R7o1GT0OhhyMBcUsF9jlmqVmz7BSkWrcRIexruUwNG6jiWixlPCRgQ8Q
X-ME-Proxy: <xmx:8pw4awKnjST-yxAH1hV_cqvQGtv1P_gyTviaG0E_4R0wJKZUi68pJA>
 <xmx:8pw4axsl4rjaFXfOcrLvB3L8KCY-2m88WR9WESxkUfCSDmcHP968QQ>
 <xmx:8pw4a_-kDssEX0X51h9qvkxXi9zFxHOw9huuIJThqELqtpXl3fttmg>
 <xmx:8pw4az0sjAUTklh8xTLdz9VVZRVbO_WnCojn23rcLVMdKSao_NGGOg>
 <xmx:85w4a2wmDL4sNLEL9g6PsnH8c45D0QU7MX2XIJW5DtW4LI26HAuUTtN7>
Feedback-ID: if74e4a91:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
 id 77EB42400098; Sat,  2 Jan 2027 01:45:06 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: ALdB7peliSfN
Date: Sat, 02 Jan 2027 00:44:46 -0600
From: "Tyler Ross" <ardentsynapse@vinculumcloud.com>
To: "Helge Deller" <deller@kernel.org>
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby" <jirislaby@kernel.org>, "Helge Deller" <deller@gmx.de>,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "Antonino Daplas" <adaplas@pol.net>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, linux-serial@vger.kernel.org,
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Message-Id: <cf235c76-6478-4ba2-b019-c52e9659db30@app.fastmail.com>
In-Reply-To: <aziIpQXvSy-dWdmk@carbonx1>
References: <20270101-hidden-console-cursor-v1-0-d30c9bbfb709@vinculumcloud.com>
 <20270101-hidden-console-cursor-v1-1-d30c9bbfb709@vinculumcloud.com>
 <aziIpQXvSy-dWdmk@carbonx1>
Subject: Re: [PATCH 1/2] vt: don't draw cursor on a hidden console on font
 changes
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:57 +0000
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 02 Jan 2027 06:18:29 +0100, Helge Deller wrote:
> Instead of adding a new function, doesn't this patch has the same effect: ?
>
> diff --git a/drivers/tty/vt/vt.c b/drivers/tty/vt/vt.c
> index 58ccb27d7ea2..0094f8d31c3a 100644
> --- a/drivers/tty/vt/vt.c
> +++ b/drivers/tty/vt/vt.c
> @@ -994,8 +994,10 @@ static void hide_cursor(struct vc_data *vc)
>  	if (vc_is_sel(vc))
>  		clear_selection();
>  
> -	vc->vc_sw->con_cursor(vc, false);
> -	hide_softcursor(vc);
> +	if (con_is_visible(vc)) {
> +		vc->vc_sw->con_cursor(vc, false);
> +		hide_softcursor(vc);
> +	}
>  }
>  
>  static void set_cursor(struct vc_data *vc)

Yes, that's a simpler choice, it also covers the 2nd patch because
putconsxy() calls hide_cursor(). I tried exactly that at first, however
it breaks a single case: redraw_screen() changes vc_display_fg before it
calls hide_cursor(old_vc). The old console already counts as hidden and
its soft cursor will stay in the text.

Here's what the LLM says:
How it shows with your diff: soft cursor on, and a VT_PROCESS program that
prints before VT_RELDISP. Afterwards the highlighted cell stays on the old
console, and its character overwrites one on the new console. Mainline
handles this case correctly.

Hiding the old cursor before the switch fixes it. Diff below.

What was tested: in QEMU only, font change, /dev/vcsa, normal switch and
VT_PROCESS switch. The LLM wrote the tests and helped with the analysis
and this diff.

Would you be fine with the moved call, as a single v2 patch?
If so, I'll add you to the Suggested-by.

diff --git a/drivers/tty/vt/vt.c b/drivers/tty/vt/vt.c
index e949c84..1bc100c 100644
--- a/drivers/tty/vt/vt.c
+++ b/drivers/tty/vt/vt.c
@@ -997,8 +997,10 @@ static void hide_cursor(struct vc_data *vc)
 	if (vc_is_sel(vc))
 		clear_selection();
 
-	vc->vc_sw->con_cursor(vc, false);
-	hide_softcursor(vc);
+	if (con_is_visible(vc)) {
+		vc->vc_sw->con_cursor(vc, false);
+		hide_softcursor(vc);
+	}
 }
 
 static void set_cursor(struct vc_data *vc)
@@ -1089,9 +1091,10 @@ void redraw_screen(struct vc_data *vc, int is_switch)
 			return;
 		if (!con_is_visible(vc))
 			redraw = 1;
+		/* hide_cursor() skips a console that is no longer visible. */
+		hide_cursor(old_vc);
 		*vc->vc_display_fg = vc;
 		fg_console = vc->vc_num;
-		hide_cursor(old_vc);
 		if (!con_is_visible(old_vc)) {
 			save_screen(old_vc);
 			set_origin(old_vc);
