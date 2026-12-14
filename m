Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F65606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8ldIjT7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C4CC10E16F;
	Mon, 14 Dec 2026 13:33:25 +0000 (UTC)
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0064D10E16F
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:33:18 +0000 (UTC)
Received: by mail-dl1-f49.google.com with SMTP id
 a92af1059eb24-1a2761c69fbso5891507c88.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 05:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797255198; x=1797859998; darn=lists.freedesktop.org;
 h=in-reply-to:references:subject:cc:to:from:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=NSGh+iatdPW3gXgvlXFDTXQYa25Ffd6ZOWKo2YI/XZI=;
 b=p8ldIjT7ZPRNToMNJK4IOIcIIqEaVmK6QScB5y58jWA+WvGSgKc2qxqQX16cRS44Um
 rhknE3ER6nGTrSpFvP1kjTtwZLEIgcTSAnUpK3ccpx6+cTnVg3MAysRCI1n9ZtKTKxx6
 A+SlHKJMQWh+UiDyQm2736gdnI9hb8blnGJSC0xzKflr5v5WWJqDNx2hg/tjDBYQGt0g
 WzPpToZi7QReB1NSzC9BtMDKDyUa3ZoWffxgXmxbZca2RVecQmq3KtolouM8DpgRZP2j
 soR6WLmCnbirUw0DerB2+xZRQBe5Vlsz6Y2uxtXdY4bsux6wg3W7LFXwpcejf/wAGRCC
 ZDuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797255198; x=1797859998;
 h=in-reply-to:references:subject:cc:to:from:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NSGh+iatdPW3gXgvlXFDTXQYa25Ffd6ZOWKo2YI/XZI=;
 b=JEuQ1aqtYlKvLmtHEzPJD2mZbKrE1jn/V88uTflJxblg7e0UGSW85iSOZO3XNXCqEp
 Zf9V7RMTtkmT8odCerMH4eFZ5gfQMPi2y3TwX5tBInjT4PpvyrTPdpTbC7WsMeW/DWyh
 US51i7Btj9IiymfH9Kuz/jPIRTxUesz3M8o62YhFpBt/gKPxy+Y+iTUbLpSZXgEviURO
 25h8hgA4yJ4AXcqDVTXmpx/n4jpOSW5kopQc/sCD63k6y3vl3ChEMSMpJN6mv/ua8U2o
 29DcBQycuO1To9RuqHmWIdWXjdsnqIJpmJ6jD0ftU8oDlVfLWm1+JMPGRLkFOmZtWPWi
 zToA==
X-Forwarded-Encrypted: i=1;
 AL+hErHfj+vdHfxk1Q9B4XNU3PiDml4oj429PxnEsE3VKLbnwZktbipUrDsO6dnabH+rwzHEMhE6I/KJgF4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+yeFTD5cl7ABkEZ3DZVuJRGOCfI141ZKlbOKFGPat0IDCRxwS9
 WquW9mXcdrHCIdOfBvh8g+bHdRUxjXvum4oGziXuKmeIv54FKoUyk64=
X-Gm-Gg: AZFdTZd9h2v+QxkChOtRWBkb29+BI5mNXXWTAlPVTY+HviV4nPXpo8V/3ac4662Sgng
 YPTfUtlUzx+lzEo2sk+pDNsyjfNuegJ0xLpqpVV0Ta6E88fRTYEQLWVqeeNFxkhV/J8mlLL3YrR
 2o5RYU6c9NAmq96JFWCvbgkPLWlwuhwj561RhPh+qYZsVvyt3fGftP0xiRvXSnnGWe1nCuqvH96
 Knp1+OdcNAlkg9I+HXavsyMIYGmCkbuxDHEzhrdzF1SA1g1Zhqyv6EBpEfTEhms3Xyiid+y+N3U
 BSHkTLML6IlhdsgJeL/DYQ5cS2SNBrjJxWOaLIis0icpLrcGYkhaHniU/0PYCwKVaKa8OuIYRP0
 //tjveUMDepB4d8amUCNpAH6fqoLrPbcznw5oKr4MPKw98GirWQIQVzj331ZfJis/yLUd+/bbBD
 klmTkgCicb0iMeRwJLiJCQ70C2BuHYVfCSpZiJBKiOoJNUvzLPsapsD03vBW6ldcm5BAXJ/MImY
 ZScyBuYSoCQUqKXEZiBM4SiuDVCBIpY62rghnVzIKnfW32m//UfvYVk6+wHH/C6Cvg7X7W7Hz1g
 4JGBcOWxDo8MMCzIk0+KXUF1kZQfMwrF2/CN4cu1U5J0BnqLIOf79i8v82bKpU3DiSGsZoXxjIt
 ccBwP05TbCQTM0R7Yq3bhn9bz
X-Received: by 2002:a05:7300:6c20:b0:389:b0dd:7f8e with SMTP id
 5a478bee46e88-389f63d1b92mr9380916eec.32.1797255198073; 
 Mon, 14 Dec 2026 05:33:18 -0800 (PST)
Received: from localhost ([186.158.238.108]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f7288d2bsm28508277eec.3.2026.12.14.05.33.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 05:33:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 10:33:12 -0300
Message-Id: <DNKHSL5QGQ0O.1UBB076SGFSOY@gmail.com>
From: =?utf-8?q?Nicol=C3=A1s_Antinori?= <nico.antinori.7@gmail.com>
To: =?utf-8?q?Nicol=C3=A1s_Antinori?= <nico.antinori.7@gmail.com>, "Maarten
 Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>
Cc: "Brigham Campbell" <me@brighamcampbell.com>, "Christophe JAILLET"
 <christophe.jaillet@wanadoo.fr>, "Javier Martinez Canillas"
 <javierm@redhat.com>, "Jori Koolstra" <jkoolstra@xs4all.nl>, "Shuah Khan"
 <skhan@linuxfoundation.org>, <devicetree@vger.kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v7 0/2] Add support for CH1115 Controller
X-Mailer: aerc 0.20.0
References: <cover.1795008752.git.nico.antinori.7@gmail.com>
In-Reply-To: <cover.1795008752.git.nico.antinori.7@gmail.com>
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Nov 18, 2026 at 10:48 AM -03, Nicol=C3=A1s Antinori wrote:
> This series add support for the CH1115 Controller [1].
> It is a monochrome dot matrix OLED controller that supports several
> interfaces such as SPI and I2C.

Hello!

Following up on this patch. Please let me know if you have any feedback.

The issue found by Sashiko in patch 2 is the same as before dismissed in
the cover letter because is a false positive.

Regards,
Nicol=C3=A1s
