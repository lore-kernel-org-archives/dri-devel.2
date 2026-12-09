Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1129606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 13:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=trCTbhbC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3DA0C10E69A;
	Wed,  9 Dec 2026 13:37:22 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C164F10E69A
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 13:37:15 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so901077f8f.2
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 05:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796823434; x=1797428234; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GWGThoe2ROuLxLxbS8nmDv1r71BOo0WhYXujZzZx96A=;
 b=trCTbhbC988vqy8pANpfU/151prPes/LodBY15fVTj4nItkLBC/5NSA7NLEgldwU3c
 O8I9N18RLXK8iNoGAuU57dnzA5MRB4G/8zTixZa5zCU1j9YuBOCns9SIAjEuY42WV4T3
 HLtAs6GEkcUjLKlaHaDCE/gH511NX/Ltw604Yx0eXz2sN2XiEUg5LU0c0mEJjzqV1LBx
 um23SBtvmdtdvN//aZuNDxnAtRKVHxLtYXiEV0UW2xh/B+hwcWfr83vjBdL+TUYDITOd
 meB9zs5oTAm6LrATtmXzKasBAGwKn0RwsVvu3pLJmuQ5KtfQ+gkV6MLLvRQTWVNnATf9
 5vKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796823434; x=1797428234;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=GWGThoe2ROuLxLxbS8nmDv1r71BOo0WhYXujZzZx96A=;
 b=zgACdC4LkaMTuQYjNHuxfN5RSW1NLkgye4z3hsKxqH1iEsuPjQ0ocJ74F25uAfhqkn
 h+wtoRoOOkOeOkXo08irUFzRX3u+SkBFYlTKOiF7v4JmKzPCsK/Jvpn6E9XCd39HeqW3
 T0pqSG1PFNjk003pUOz1ftgtfnDVlObcN9+JIWKF4MuPuc7KqBKEDeGvwaC/QrahDFju
 Hc0NLXd3gwOoSXCDELrR78NAay09YPHUFTlowol8GT9kf+pJ7r0W/Iwm+uAJevdUge6V
 igvDhCx+wmj8ZNqwEF8nacY1FBKSSr2Yt4H/LzjMXrQ3TnQcFWCFa2vfeSnOGppNGBZs
 DRKA==
X-Forwarded-Encrypted: i=1;
 AL+hErH9qpIyvdFwiiqtTN2o5gVuusy399X5H67Igi75RdpG5u9egFYFuYKlW8VE7PeGYChI3eOItOKzKgY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH+N0JoCTxTC7hr/GkIa3aSUTLgGMfEOXgOn6qp53/ZqwD9ZqP0
 0EMo/Bj1P9sm7EFfsF3j1iN9+ZxfznDCA5DCzCgdFJPK9Pb4KgqWDL0/
X-Gm-Gg: AZFdTZeJh/hS8qn1IgEOfJe+80tAgDnbn0an5LRumVHS72o4pu8Mbw57lIYCt5DgcMJ
 SPO80BtiztGjNj8HWi3QkDKabv6J2a8jUUexa5XKJbJMIPrMIc5h+6QecWQBtnba6WxAYpXRyeY
 ZrqfLpTwsyaXZLPdPNn59zOGOhj1CrYRu3KYZ0/CVuLVXkZlGf8fM2XHTBUWZtnK47VOJnjm6ZT
 Jw5BGYOtc5EA20e5638+1uzfgikLACbWP1B21w5eNCqFtD+ZK488Scg+3TJnzTeY3SgcojwlhUd
 A3H29reAq68kqworbDiN8Al9PZrlDGamtFQScbsNiSzLxOTLRbv1ZeYvP77oI/kCeZ6GoXLtMbj
 7gWojMufAX6ppOqtsMnRFc1UE3SuvZTCXA9SEO0cOpaZWAelXC1sMmQpi8P0r1SgjmwN/XwEd5e
 Fp3w7bz3zOWCiDpjVDlwTvsCLMbhZT32sCS94w16W1zLo2VhRxjeV2QPYYd6hZW4SouyWmUioUG
 GvIDgomjQugzKwB47+1i6wQvvwDMa0Qnn8OZOA3XJI6Vj+VnCA3tThTvC1Z+qnD/g2V7AbI8cf/
 5AtX8N1qr8nCUPUWj2DkoKwy1J8NUv0=
X-Received: by 2002:a05:6000:1cf:b0:4a6:d298:8328 with SMTP id
 ffacd0b85a97d-4e04d345afcmr3835617f8f.54.1796823433585; 
 Wed, 09 Dec 2026 05:37:13 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0298adfc2sm6372336f8f.48.2026.12.09.05.37.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 05:37:13 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Harry Wentland <harry.wentland@amd.com>,
 =?utf-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito89@gmail.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/vkms: init vblank after modeset
Date: Wed,  9 Dec 2026 14:37:05 +0100
Message-ID: <axlY3HIZC25cC6ii@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179682289807.2752957.14542667601623158033.b4-ty@b4>
References: <20261209090712.478143-1-oaroraetimis@gmail.com>
 <179682289807.2752957.14542667601623158033.b4-ty@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 02:28:18PM +0100, Louis Chauvet wrote:
> 
> On Wed, 09 Dec 2026 10:07:11 +0100, Oarora Etimis wrote:
> > drm_vblank_init() registers its drmm release before vkms_modeset_init()
> > allocates the CRTCs, so the CRTCs are freed before the vblank timer is
> > canceled. An in-flight commit can re-enable a CRTC after
> > drm_atomic_helper_shutdown() and re-arm the timer; the timer callback
> > then runs on freed memory at the final drm_dev_put().
> > 
> > Call drm_vblank_init() after vkms_modeset_init().
> > 
> > [...]
> 
> Applied, thanks!
> 
> [1/1] drm/vkms: init vblank after modeset
>       commit: 45fbe4a3df446c5beebba91b5c4cd2c377e8c7ed
> 
> Best regards,
> -- 
> Louis Chauvet <louis.chauvet@bootlin.com>
>
Dear Louis 

Sorry,please hold off on applying this one i found problem, and I'm working on a v2 ring now

I will send it soon

Thank you,
Oarora
