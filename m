Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A23606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 20:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nc4OXY1J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C2E310F230;
	Sun, 13 Dec 2026 20:05:49 +0000 (UTC)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com
 [209.85.221.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 46DAF10F230
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 20:05:42 +0000 (UTC)
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-491971ac844so2047313f8f.2
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 12:05:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797192340; x=1797797140; darn=lists.freedesktop.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=iXnTE+ysVLyJEoTQ/G70uihmvHTv2uLAsMk+vjyU7k8=;
 b=Nc4OXY1J3sQEOqdMC022POm1HqssW2/xbCbvcqMIQuTHX61+nGUxhM/1tbnQTrWBgn
 3DYy0O4ff3q75XAjRbC/xDAI9/xzZ7IZG1kugTEz2x07YyQzEI/qTquz7CWoP2rwVBVk
 MvpRY314hHxUpYKNuoslJ98BI2Bkbv7NHKyWXkhz4tY6b6L9wBOYog+bIieD09kZM7yT
 xLSLThWWz8CoeqESSKxfKkZy/PPmpauKbBC2y7PuMfLA0pRy7AvLde8gpFDSXoFTvQet
 CyX7hkPh1xYjoqX3DSygZRfqzPBS0CklPdP73nu0rphG7vw1OBEdSdPC9CPFYdproYcN
 /T+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797192340; x=1797797140;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iXnTE+ysVLyJEoTQ/G70uihmvHTv2uLAsMk+vjyU7k8=;
 b=g0FboEVM2XuHdFMrO3hL9+NtEYE60UmXsumHAkBX8eaixJ63wFP8OYLqpGD0nG6uDR
 BPA4KOkCPTn36siEusKEjlXaWvk6D86hfqmVzvJDs2gcOYOxsvfA2P5TPKq9kb/6IaZO
 i8hObBB3cDPI5ThhKc/1fQBUm89GWPVItWlBZyuMeLwaALb5gUXMZHTRlF9Aqo3p6jOm
 gJwQIq7UJpKdbmFYYy14Qw8UesBo1XXHqD2lA2qQrH+euyHtxJ/H64By/HB7zAkyhN/v
 +9ER0Um5iXEwuYg1JTzDHnti9BtCVIZGAjqJm6Db9HNwCM08Jn3rp5Fpvn57okPRTBHL
 bucg==
X-Forwarded-Encrypted: i=1;
 AL+hErH4ukTgRBegBNpwxgUqldL3k8lzKoRU9af2SSNZBInoIyDU/ADP53pNmrfe5fWmtbP05glgJh56HRE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFvX5+RroPsQO26633zCIqK0v1VxI88NYnUHu1AnGpG6zjI0Fx2
 7rz7xuzr74ZXcDyQnLQIRbVbkOWiWvPGbvL98A5Fqn6hpevvPT/RIbOK
X-Gm-Gg: AZFdTZfqEm4PIkgvkdFArcuTS1BBUldg1uOlRFcZ40tpTG9MYPoBHkswA6+QLhgtHGE
 B4yQ0Xo+HaLZV0lZus1R03ILqVTK5jlsgDpae5f0bT7glcdZLJkc8XzpRZTXdGivxfhg7ZdumAH
 aOBYaOOqi07mCIa5LUBVfHhgzNR0IsQ0VcY6nPlvnpbixHlGeSNfX6/ZxZUeS/GWgUWbwIXguX0
 tRCHeomF5+nzyjP99rlV187UiB2j+voxfolMFstxnJxpC7UdSgqoQ2Z+CR8QRSE4jUFQ5wb2hsx
 JFRglt1RTjqxiRxqVViGRlalFWdQImZNrsq2eDMx1NMpoNwpJCz40qxuBFXefjIYsbo8bigmAcO
 kZmzHhZAtSmg8wPTsgXACMYQQFPrpJyk2U77W9BDZy61hK/Sgt2UAX3/8rYUK1ExdFUANLVdusN
 yyeSBSo6Bs95W5CLHpKYCsGQixicXms57YbU5kAeCIAroiU3IYL3nXZOBtRJxeGyw6H/HJTbELH
 B7k1u8TlInXU6yhd+As8zz9/RmImz4sdzPAvQj01MtPSRA7EFq2UguN1vNcjajpSL5s4pw3epFR
 aXSARL2y3pp9jFB8xNDlSbxfkYcYsknYaiWJoQ6jQeB+S5qUVgWiIbWfkLENrAmgWhJAuBkPnXP
 oJfQmNnolkfAY8YPDkC1yGtfD4iOG2g0UEVA1JR8b2PXYkXoS8f1GLJkxVXmqaU9GUCROQEWDIq
 w79h+/5z6oj+DFhg==
X-Received: by 2002:a05:6000:2210:b0:4a4:7328:21f1 with SMTP id
 ffacd0b85a97d-4e55a2125a8mr6438382f8f.24.1797192340467; 
 Sun, 13 Dec 2026 12:05:40 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64a1518d3sm5884065f8f.8.2026.12.13.12.05.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 12:05:39 -0800 (PST)
Date: Sun, 13 Dec 2026 23:05:35 +0300
From: Dan Carpenter <error27@gmail.com>
To: himanshu bakshi <himanshu.bakshi478@gmail.com>
Cc: andy@kernel.org, gregkh@linuxfoundation.org, dennylin0707@gmail.com,
 cenzhang@linux.microsoft.com, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: fbtft: remove macro trailing semicolon
Message-ID: <ax76jzT9b4hV8Dc9@stanley.mountain>
References: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 09:18:59PM +0530, himanshu bakshi wrote:
> @@ -363,9 +363,9 @@ static const struct spi_device_id spi_ids[] = {					\
>  };										\
>  MODULE_DEVICE_TABLE(spi, spi_ids);						\
>  										\
> -FBTFT_SPI_DRIVER(_name, _comp_vend "," _comp_dev, _display, spi_ids)		\
> +FBTFT_SPI_DRIVER(_name, _comp_vend "," _comp_dev, _display, spi_ids);		\

On this one, why did you add a ;?

Be a little bit patient with us.  Normally, wait two weeks before asking
for feedback.

regards,
dan carpenter

