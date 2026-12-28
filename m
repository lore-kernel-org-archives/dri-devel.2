Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C187606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QzyNl5Hz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C26210F507;
	Tue, 29 Dec 2026 10:25:44 +0000 (UTC)
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com
 [209.85.208.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F8F410E17A
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 22:53:02 +0000 (UTC)
Received: by mail-lj1-f176.google.com with SMTP id
 38308e7fff4ca-3c344338b16so51427511fa.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 14:53:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798498380; cv=none;
 d=google.com; s=arc-20260327;
 b=PO0vKLqvEnxdq6DgeRceDhg+fbrJytV6YdiAfw4EZb9cu8puhvMe2Ov2P9DJcrSz/1
 V8sg8vtlfiHcI9NNrZbJiXoUkL21+TxlUdQbiXfaAJiA2thYQJv3eIbIzhaE9Ay5kYcz
 VK6rhdVUxpfX9eA4qXCmqmxuwPA7znrFPpxpsIyPxSeu4Sjp3sWridh/TXPo4AaYt64p
 xCbE8bgOUKECA8X0ZNKKdUfCFnzZL9O+tukGHQhhFU2mGXBAVu6PoMpcJX8DvJkqthG4
 bKeATZYv7sr1Yiz0+68qw5OtK4fVpHe8jG3m+EF2bepu22b0bCIt4w7xVxVWCNICT4WX
 tD9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=70Lp/8n3+YS3CEsRkV5gz2CzCV4Yc4/xALzoXu9kghE=;
 fh=dk1Nx39M/p6ikS+0rq5GzLKtpq0XDtxpoeVClKIKmec=;
 b=hekZxNG/N3RF3S73Q1DJ+7KtDvN+cM3YMgsgO2ldp6V44Pj7/XMJ5SRHDCIDMmHabM
 hafPIouBQvMp1ZU1XV8sukz5TyKtAeeR1bef6XOZTYMQK/INZaTy+An7tk3wSA8ZU2j4
 5nYM1p0sefDF8WUofHSrerSdMKlJv/TUWnTVhacDkaxWgqRZ2mGgIY3DJueHrGGiZziY
 sWY2FtP3FYUIwnZD3G8pyuxLwyzpme/JoLTpjgWdXtib9/Z2soYsDmNhyRaUXUXRTLoB
 YDi2caFvIwnQKfmDF6Oc7zp4ue163KAY/2wqVVjyw/rzX8yPTmDrMyp17ljsuVBzgf9D
 WbSg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798498380; x=1799103180; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=70Lp/8n3+YS3CEsRkV5gz2CzCV4Yc4/xALzoXu9kghE=;
 b=QzyNl5Hznpb2Ht43GCKjefiEajlpNp84wacNm5qIhbxpRycOgoI32+MJUzY4YRpPWz
 6RwpWZXysvURVjBIYtdKxqiWhyfeTzV8JTgYsVRkG7d9Xnw4XnkIsyvl4IW+UrDctW/z
 wpcZsylFO6H4vooPAoioEpYF+WCr9uEW26NATEfNsqigHqpuPm3s0LylUp9pBgoIg86i
 AJQaSAZjOCdbEX5+VNBhvvCrRnrlSzeCtoxjsCT9BpyUn/8+HejhSvAhXmwvrLV3iV+W
 dxNjsYdk3Ph+S+Rgg7tjMGA9Q0OONxMmo0zu83MvC585ESqpJBBX9A+onBQFadSjsNel
 yW/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798498380; x=1799103180;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=70Lp/8n3+YS3CEsRkV5gz2CzCV4Yc4/xALzoXu9kghE=;
 b=xsjpapnMwUrrrecNlDGic/eAQ0WTdjNP/Z+3bJUISBwbD/PMhX5m3IMzAjVJs878Pq
 CFqYFYYXyy/cpqDmgFRZo/Rhhn4rUmou/Ha5+JMoZDy8/slcBTkgPVJdBrdQMBPnH75u
 mugPbuEgxav6HnLardpi8xxITu1Rb3GOxv8Q7eD/kPwocpE07FRXhGW++U8pJKKDMHUT
 4DW3ElX0WIjcbppGI5PzpldTccT38esX0GXSEG8/OpXEx3KOBU/E6L0nV2VdKn+WiFS1
 IJoZqGnT1uyCig/bhAxZvWWaMBXD/u5cwy2L5MsTYhy4cKeQJG5PHqyFoKieqvHZ41+V
 XC4g==
X-Forwarded-Encrypted: i=1;
 AL+hErHLObGI2Gn1B5Xip2HnDvhkiIbOqrSbda3YqmC0bytPvHISuDgseF8AgG8i0YfMIU9+k6zvUatvulA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHrgC7Fv6619rp8J+0gDT9UiwZ1PP3CgbtfADmBQLAsMJ6IW9Mp
 aXSpz3EWEWICcQXYTKBbClT8cKXWrJH+DbHSmTFysQ8NHuW+xkkeS6Am9xNC+5nBAj9GhfuFDPq
 Jb6F9OPceydwZWTb2VJEiP6yxEM8eFgQ=
X-Gm-Gg: AZFdTZdUHhWhoHpjsopIkFHKHIjDlhNTU8aPD8mdjLk5oLFkURNAnAzmexwrO6PJL+2
 qLiZVsFx9TSmn11Xnm8+cyomMMzkzV8JBfCA+DJpSDQe4n8XycMtiDyUR5rKE6HXENbnFgmL9KJ
 4lLdOQlrHvJRivyQUWqvPYReO+b547pzShGIODo9FSTwvcWqdZXOCQ0Yyb1xxZOCPolzcPsY8vO
 heaVAokD8S8ph+pApolhi1BIWW0p9ztlVlv3KbTMXW1Tcu3bAP4jm3zp94jg6sl80ZIQrAvQsOk
 U1U14sCiVNZgJANYzPR2FmoSu12LqMixOy2Tmh5Tc1CuQ0AtEvzfHCRxk/hVsFEiew1jWiDpZPI
 sEj8mE8FTz4Oer4mTLRrMgFCfMZb6CNXUlVVQv7GbrO6ASimjvWcyEuEje+800Yhm4rikOFBzwi
 4aZEsvasV/bzQ1zQ==
X-Received: by 2002:a2e:a98d:0:b0:3b8:71a0:72d8 with SMTP id
 38308e7fff4ca-3c1efa31233mr45197451fa.11.1798498379916; Mon, 28 Dec 2026
 14:52:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261228081652.222726-1-supernitsuasnowpee@gmail.com>
 <721399ae-9673-4e93-bb53-68430cefde3d@gmx.de>
In-Reply-To: <721399ae-9673-4e93-bb53-68430cefde3d@gmx.de>
From: James Poulos <jamespoulos113@gmail.com>
Date: Tue, 29 Dec 2026 09:52:47 +1100
X-Gm-Features: Aa3M54pFksa9GZ9Qd5jS6Axx5Pr5dE6K89GsTgbRp5wsF3wXFnLiS6tMEslYtkc
Message-ID: <CAL=YPnUJVaMH23dNdbd+WXk3waKwqAqos_Y+YhBOLpjssQzSaw@mail.gmail.com>
Subject: Re: [PATCH] fbdev: omapfb: Request memory regions for DISPC,
 DSS and VENC
To: Helge Deller <deller@gmx.de>
Cc: tzimmermann@suse.de, linux-fbdev@vger.kernel.org, 
 linux-omap@vger.kernel.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Tue, 29 Dec 2026 10:20:10 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/28/26 11:24, Helge Deller wrote:
> I really appreciate your work, but I want to have such code tested on
> real hardware. Too often I had to revert similar patches.

Hi Helge,

Thanks for taking a look. That makes sense, and I'm happy for this to
wait until someone has tested it.

> Isn't OMAP an embedded device? If so, then there are usually no possibly
> conflicting other graphic cards, so there isn't a real problem either....

Agreed, I'm not aware of any real conflict. This is only a cleanup for
the TODO item, not a bug fix.

> Maybe someone with such hardware can test it?

I don't have any OMAP hardware myself. If anyone on linux-omap has a
board running omapfb (CONFIG_FB_OMAP2), a test would be very welcome:

 - the display still comes up as before
 - there are no new "can't request region" errors in dmesg
 - the DISPC, DSS and (if enabled) VENC ranges show up in /proc/iomem
   (read as root)

If nobody can test it, I'm fine with dropping the patch.

For other drivers on that TODO item, would testing in QEMU be enough
for you, or do you only want these changes with real hardware testing?

Thanks,
James

On Mon, 28 Dec 2026 at 21:24, Helge Deller <deller@gmx.de> wrote:
>
> On 12/28/26 09:16, James Poulos wrote:
> > The DISPC, DSS and VENC drivers map their registers with devm_ioremap()
> > without requesting the memory regions first. The ranges are therefore
> > not marked as busy in /proc/iomem, and a conflicting driver that maps
> > the same registers is not detected.
> >
> > Use devm_platform_ioremap_resource(), which requests the region before
> > mapping it. The mappings were already device-managed, so their lifetime
> > does not change. The component framework releases them on unbind, which
> > allows the regions to be requested again on a later bind.
> >
> > The register ranges of these blocks do not overlap in the omap3, omap4,
> > omap5, dra7 and am437x device trees. The omapdrm driver already uses the
> > same helper for the same blocks.
> >
> > Remove the DSSERR() messages, as the helper reports errors itself.
> >
> > This addresses part of the "Request memory regions in all fbdev drivers"
> > item in Documentation/gpu/todo.rst.
> >
> > The code and this changelog were generated with Claude Code (Claude Opus
> > 5.6), which was prompted with the text of that TODO item. Compile-tested
> > only, on x86 with COMPILE_TEST. Not tested on OMAP hardware.
>
> I really appreciate your work, but I want to have such code tested on
> real hardware. Too often I had to revert similiar patches.
> Isn't OMAP an embedded device? If so, then there are usually no possibly
> conflicting other graphic cards, so there isn't a real problem either....
>
> Maybe someone with such hardware can test it?
>
> Helge
>
>
> > Signed-off-by: James Poulos <supernitsuasnowpee@gmail.com>
> > ---
> >   drivers/video/fbdev/omap2/omapfb/dss/dispc.c | 16 +++-------------
> >   drivers/video/fbdev/omap2/omapfb/dss/dss.c   | 16 +++-------------
> >   drivers/video/fbdev/omap2/omapfb/dss/venc.c  | 16 +++-------------
> >   3 files changed, 9 insertions(+), 39 deletions(-)
> >
> > diff --git a/drivers/video/fbdev/omap2/omapfb/dss/dispc.c b/drivers/video/fbdev/omap2/omapfb/dss/dispc.c
> > index cbe3cc545131..3c2c0c3423f3 100644
> > --- a/drivers/video/fbdev/omap2/omapfb/dss/dispc.c
> > +++ b/drivers/video/fbdev/omap2/omapfb/dss/dispc.c
> > @@ -3902,7 +3902,6 @@ static int dispc_bind(struct device *dev, struct device *master, void *data)
> >       struct platform_device *pdev = to_platform_device(dev);
> >       u32 rev;
> >       int r = 0;
> > -     struct resource *dispc_mem;
> >       struct device_node *np = pdev->dev.of_node;
> >
> >       dispc.pdev = pdev;
> > @@ -3913,18 +3912,9 @@ static int dispc_bind(struct device *dev, struct device *master, void *data)
> >       if (!dispc.feat)
> >               return -ENODEV;
> >
> > -     dispc_mem = platform_get_resource(dispc.pdev, IORESOURCE_MEM, 0);
> > -     if (!dispc_mem) {
> > -             DSSERR("can't get IORESOURCE_MEM DISPC\n");
> > -             return -EINVAL;
> > -     }
> > -
> > -     dispc.base = devm_ioremap(&pdev->dev, dispc_mem->start,
> > -                               resource_size(dispc_mem));
> > -     if (!dispc.base) {
> > -             DSSERR("can't ioremap DISPC\n");
> > -             return -ENOMEM;
> > -     }
> > +     dispc.base = devm_platform_ioremap_resource(pdev, 0);
> > +     if (IS_ERR(dispc.base))
> > +             return PTR_ERR(dispc.base);
> >
> >       dispc.irq = platform_get_irq(dispc.pdev, 0);
> >       if (dispc.irq < 0) {
> > diff --git a/drivers/video/fbdev/omap2/omapfb/dss/dss.c b/drivers/video/fbdev/omap2/omapfb/dss/dss.c
> > index 3624a7fbdca8..172298a3cff2 100644
> > --- a/drivers/video/fbdev/omap2/omapfb/dss/dss.c
> > +++ b/drivers/video/fbdev/omap2/omapfb/dss/dss.c
> > @@ -1066,7 +1066,6 @@ static int dss_video_pll_probe(struct platform_device *pdev)
> >   static int dss_bind(struct device *dev)
> >   {
> >       struct platform_device *pdev = to_platform_device(dev);
> > -     struct resource *dss_mem;
> >       u32 rev;
> >       int r;
> >
> > @@ -1076,18 +1075,9 @@ static int dss_bind(struct device *dev)
> >       if (!dss.feat)
> >               return -ENODEV;
> >
> > -     dss_mem = platform_get_resource(dss.pdev, IORESOURCE_MEM, 0);
> > -     if (!dss_mem) {
> > -             DSSERR("can't get IORESOURCE_MEM DSS\n");
> > -             return -EINVAL;
> > -     }
> > -
> > -     dss.base = devm_ioremap(&pdev->dev, dss_mem->start,
> > -                             resource_size(dss_mem));
> > -     if (!dss.base) {
> > -             DSSERR("can't ioremap DSS\n");
> > -             return -ENOMEM;
> > -     }
> > +     dss.base = devm_platform_ioremap_resource(pdev, 0);
> > +     if (IS_ERR(dss.base))
> > +             return PTR_ERR(dss.base);
> >
> >       r = dss_get_clocks();
> >       if (r)
> > diff --git a/drivers/video/fbdev/omap2/omapfb/dss/venc.c b/drivers/video/fbdev/omap2/omapfb/dss/venc.c
> > index ed283029ad95..c9082689cd44 100644
> > --- a/drivers/video/fbdev/omap2/omapfb/dss/venc.c
> > +++ b/drivers/video/fbdev/omap2/omapfb/dss/venc.c
> > @@ -806,7 +806,6 @@ static int venc_bind(struct device *dev, struct device *master, void *data)
> >   {
> >       struct platform_device *pdev = to_platform_device(dev);
> >       u8 rev_id;
> > -     struct resource *venc_mem;
> >       int r;
> >
> >       venc.pdev = pdev;
> > @@ -815,18 +814,9 @@ static int venc_bind(struct device *dev, struct device *master, void *data)
> >
> >       venc.wss_data = 0;
> >
> > -     venc_mem = platform_get_resource(venc.pdev, IORESOURCE_MEM, 0);
> > -     if (!venc_mem) {
> > -             DSSERR("can't get IORESOURCE_MEM VENC\n");
> > -             return -EINVAL;
> > -     }
> > -
> > -     venc.base = devm_ioremap(&pdev->dev, venc_mem->start,
> > -                              resource_size(venc_mem));
> > -     if (!venc.base) {
> > -             DSSERR("can't ioremap VENC\n");
> > -             return -ENOMEM;
> > -     }
> > +     venc.base = devm_platform_ioremap_resource(pdev, 0);
> > +     if (IS_ERR(venc.base))
> > +             return PTR_ERR(venc.base);
> >
> >       r = venc_get_clocks(pdev);
> >       if (r)
>
