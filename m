Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FFF606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwMnMpLM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 036D710FBC1;
	Tue, 22 Dec 2026 18:06:19 +0000 (UTC)
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com
 [209.85.217.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0E3B10FBC1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 18:06:12 +0000 (UTC)
Received: by mail-vs1-f52.google.com with SMTP id
 ada2fe7eead31-7db135ccd09so496248137.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 10:06:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797962771; x=1798567571; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=z5aeGfH3IYtHUR76crsDqU24js/dKxA3t9XzUnDpHNI=;
 b=mwMnMpLMUwySwlwTgDayCZ4/x0k6de7Br0oOCFxtPKMpQMEG5kJ0sdQZ3dE8ux0zWd
 huK0tXYbZKufekjhP/xr20FdCoIPPpOGzPXErAjRnBRRZbhNAJDVK1fWnoOiHaElNUwn
 mJLS3JzlRTwTB4NB8bikaCR79Hn2mrKNAs73Yu8V1Z6QUz3DjzkDmoMRI6QMSF2OjYbb
 OQWMxyu0rZwk6EbqCcZMJ1atW0BaMN/Zch7UFkLnYDoLPuoyzYgg/4jDxGiFGa0zS/Y+
 BErWXtNGJafoisThS6SWJONAyLOK45x+O91C7JKDtAheoZu9k8/kCddoh+El0RL56F3o
 +oRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797962771; x=1798567571;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=z5aeGfH3IYtHUR76crsDqU24js/dKxA3t9XzUnDpHNI=;
 b=FHvUW8ieA18WxOzDk0HYLM25O+9pmHuf/dNIs8hWrtDkhYhSQk6qFo7DQRS0MPQrQl
 7hJLzkgqlKkuDpEdFaaqCgi2D07WV6idcxOMPW/ZAmVOgZpxxDrgSlHv885hejqd+DWE
 R5t4z+jrITpGnM6tcLcemwolAqgYNMQcH6RGzjmYNh1Yqw+kYHgtbUbIcbvl61W12dSH
 iKIMmyu8oh0xV6efTWVyV6Za7S72lfp+Am1IrZzC4pLDyeEVqM9XS3hO1F4x+5a0zypJ
 wysNmDIz4UDUlXxa53w9kSzQxbPZKsliIMvXx6tGkJus1S6hZnWjypUCko+dvdiBx3+G
 mJPg==
X-Forwarded-Encrypted: i=1;
 AL+hErHZqSXgawR1FelG0jtk8je7Hf5U3r/qXraFw+dqV0+6sjji8uFtXNJw5xdbF+/S96kTXN4dxrs+g64=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEsg4mtCgSsr3UcGR1xjm2FA831pGfdtxjcPouqbSeLZaoRDIQp
 T8MzJzzXhcHOxxi/mc7Zz8PfcepDu9hKaSi6zXVRfsLQn9TAoeX4u7TD
X-Gm-Gg: AZFdTZfv1Viaf5OBWiQgQDGVwJua3Y0oS9h1G3T9nKCt9+RZQrhLfAadolzeRyCOeht
 Un8cUMBZoXfTaSO7mR4voMSW8+7VlPWzIYAJSgAmeMLM4US8dwyio74t+4qFgjpXWPexwL49PzT
 NnFdt2z+gGmDFjh0zm8ZZXw/d6YiLac0aHlrCX4AnAaS++o6L/iiqHXGs9mz8q81+VBp5cwp4Fj
 N9dMnjAifyukGujGIorIPzLzdIT+/k7bS6PyJgpxXDyu86Qrmze0morG9DFoeKoZvyEIkn3IxK+
 OYuEb754biLYT19R9eFJwdsHVd+JyIpOCbA4LC0rQu6izcToNG1WtoNdwALkqceITGNuVId5xL5
 8H9486+FmAbxzZcVmNZvXuRLuR/ZF3DnNQDCrZdCZ2r05e+hRT9OumTQ3MI2q4DeLFOCZFBc1uP
 CCLXfujp3iVJkn04pYnN1b9+k26qVsdUSaPHdpnhjR+SYMM4cCPO8sL2I76OSEbstt9S9EyJHaF
 Zt/SD4skbJwtJwJsdK/IzYBqc1t7pq408AMv5z0UnS0UQtgzM9xLL0nv2Dvd+d2ohgUfWcC6dex
 GbEzUXWmfV3PhA/V5liBUDi6jS2ieTj1mGBWWXmZVW90kAl74fGhVWVHWtYSoIbTL4Fqo5ciPae
 q9EAeIoUsfZtx/G4F3cCaqmNOyBFNEBI4C6g0XuRzJJ3Kzv5pJQkXIfjPJfD5MERts6I=
X-Received: by 2002:a05:6102:5345:b0:7db:806c:39de with SMTP id
 ada2fe7eead31-7ddc003a146mr1171530137.25.1797962771445; 
 Tue, 22 Dec 2026 10:06:11 -0800 (PST)
Received: from localhost.localdomain (c-69-141-67-19.hsd1.nj.comcast.net.
 [69.141.67.19]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9246ef4244asm86691166d6.41.2026.12.22.10.06.10
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 22 Dec 2026 10:06:10 -0800 (PST)
From: Aditya Tipre <tipreaditya@gmail.com>
To: ssaha2000@gmail.com
Cc: louis.chauvet@bootlin.com, dri-devel@lists.freedesktop.org,
 oaroraetimis@gmail.com, hamohammed.sa@gmail.com, simona@ffwll.ch,
 melissa.srw@gmail.com, corbet@lwn.net, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, tipreaditya@gmail.com
Subject: Re: [PATCH v2] drm/vkms: Keep composition enabled for concurrent users
Date: Tue, 22 Dec 2026 13:06:05 -0500
Message-ID: <20261222180605.1922-1-tipreaditya@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <c5957e58-802d-4a4a-9808-7f043e36ebda@gmail.com>
References: <c5957e58-802d-4a4a-9808-7f043e36ebda@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

Hi Sidharth,

Thanks for testing and for identifying the writeback-only case.

I've rebased the patch onto drm-misc-next, included your Tested-by,
and updated the commit message to describe both failure scenarios.

I also reproduced the writeback fence timeout on ARM64 QEMU.

v3 is available here:
https://lore.kernel.org/all/20261222175926.99863-1-tipreaditya@gmail.com/

Thanks,
Aditya
