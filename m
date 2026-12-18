Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04C1606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pqBlqJde
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 13F5410E7E3;
	Fri, 18 Dec 2026 19:17:20 +0000 (UTC)
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com
 [209.85.219.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B18EA10E7A9
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:17:02 +0000 (UTC)
Received: by mail-qv1-f45.google.com with SMTP id
 6a1803df08f44-9244003a207so15756426d6.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:17:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621422; cv=none;
 d=google.com; s=arc-20260327;
 b=rBd4StQMP80PPKcseE8/h/OgFPHWXL7GBDojFfRTR0kvLtY2EQkhE9tCLpoXRGiaGT
 UpOLW7N/pB/hXo3upGytw7R0EW7f8K6h4pqWR9lhvIVdGiub8CVvz1999EnqzctOxPy0
 bg2Uqxnr8RnqsNNUOnkL5s6HJ4EXl4RHD9OqH920qcKT6Ehzx4UGFUzVHCPIP13qHiNe
 AKrypA0KznWKjjHDYtrlphNEU8poF7EIE5qDAuoUPhcDTEhC3+RstV6YjG7SkDN/FwI1
 V0GPMPe4t2ryoTiMg+BdofvD+mgqzDy4Eezl/2dGHBdvqyYS8PfojBJyDivhExXHKBA2
 NMJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=gjrPtc7T9PAT/U0iH4SWEIY8KXC3rlb1ymWkBEZFNwg=;
 fh=YgE7EnHkdLz73u1dUpg5x1X9hBNtbQnXWNGURDMoDqg=;
 b=kzJm63e7dqwV2nw5nXKXgAaAR4V/F5bJYNcU8zK/6JNJXQJt8JZWLmfSDG7gjHt1oM
 I5J6+qcmtrnB5RQfxOEN8jM2HpmEzn6PWubp/b6NSBbE71uqypdeonbjPmueXi3beIjb
 juan1mq9TfghbNYugHAswKvi1F5BgR2zBz8KaNX10OlAALzyeMbMhu6uJiwGta7FeQmz
 tdkbJC/84EN3M0AcqDiq/xh4niYqIk6Am0cXLSGvLUAo7r1I7VRfGkT5BRF4OrVYR4mS
 J+XQRI6Q4e4RhBg6Nf1eFxdirkt0w2WoYKAF3HUFAY4ihDvZluqt9N+kTx39s52COa39
 w6Kw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621422; x=1798226222;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gjrPtc7T9PAT/U0iH4SWEIY8KXC3rlb1ymWkBEZFNwg=;
 b=pqBlqJde/+YvzYPsSLLUM4hoEafkXmUJ4lL54t7k8paUcpVIhqpH4eTKW937PqMfa8
 gG+ye+IHeK9QQ5w2d4q89NKEXd6igSaaVsd140W/fnjRABossY/CqBDHDs1/Wipu31UH
 F+UJ+gZ+d88yypsLJJyAS2dFpGYzqFgYzyRMxyWg+dnoJfkNiDztn2JazU9kfhD75aek
 1is0ti+sBfnNGsq/tNCXW7BcqzfVrONrXyENkzpGoU7ag1TqxRdg9d5WgP91d+KkNsx/
 +Dqi4+KRtIhqlQ8k/BkYyktQCBtw5VEWtuTT083IhYGUFxj5lUnqZz+/hA6ciB9rVpFd
 hRzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621422; x=1798226222;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=gjrPtc7T9PAT/U0iH4SWEIY8KXC3rlb1ymWkBEZFNwg=;
 b=mryeXPKf3FVc32WOtZB2G4BS6tA2yuNyNVC9LGUZ2tcR8+6KsjWS4muMW9UMTkiXn8
 eY5WgnHHWdNVC0dVIIfJY8D0gXGqlHTyXniiJ1BjS5IhH1gXetO0dlEOgsaoadHqQ9We
 Lv3UdEolKS68CJUvKJXoLCInFUqwSBAmdaXYyFfhVrkAQN3O1LE+E83jpCxpCppm5u7J
 BnA+zCg5cF2IkfEOPMGvpjWksr6HB/V/Tv3oFjrYqHAssGbHg9aTa1m6G0r4Qa9DPBqI
 PxSL4izeQPk4WXCrf5vCWBn4nne4WKlMSXjyqG7cIENZwmtWCphLbM7jlDUOqJEErQ6U
 VSXg==
X-Forwarded-Encrypted: i=1;
 AL+hErFk4k4al50dJhqx2Ucnb3smREoq1NaNOChdzsOrhlne3P6pWRAa7pabYd7voCPjUYCRZi9hzRgCcQw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHjZ8YAgWbpACuTNTykhcb7IceAOM7VT7f+7B0qDf+4YQN47QfC
 qDuS6/oeBd44ir9C2rE69Z2Vp6GF9REtaON+W2X17bQOTJgLjPz/J8P1kDSPndqrNhj9WwLlBv9
 CbOXJnNIkk9tRI4v9DKlzh0h/AmXFKJ7zusmvSq9u
X-Gm-Gg: AZFdTZfXsSK6YbVU+fh8b0/RWQXeFU+il9VQnD8wMUpUcnqHtPKluHCiB50vNewvOKC
 nI5PomFvw5bKD+UMB3k92jRK5V0BFqJexm+3kPxx6eYz1Kt1bfXrbk0y+Hda4wXUtbXjdUJdCAK
 YJk5T91riDUiY1s3VfIBcYEeXTYE7b4gjwS6bTdqx0KCauov67PQJ7FYcf1A9vORJiE6Ko68Unj
 gOaNTLIzz2AWeQbiAeyS7iUPiGQs20500c4ProOumiNe4a1qutPe/0XFSOOmPA6445d7DDdDQYX
 BvU/KGlZ71BFOujaVPMergf1lxdGSL3nVgmZhVx4bqUur2xCdZ/Q9AwPAhnkrJfCfRmKC/aOvHD
 hQIxMVALQL1kbkN7J7+YCqzeTroJfBTqWAlwP4WdxOc7YCEmtjFqe8sKZeqkrFvg6g5QkUgfHqw
 3g/V8OVcrCmw==
X-Received: by 2002:a05:620a:5414:20b0:949:7270:b95 with SMTP id
 af79cd13be357-94f122e6a56mr875994785a.32.1797621421201; Fri, 18 Dec 2026
 11:17:01 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:00 -0800
In-Reply-To: <20261218-vkms-all-config-v8-18-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-18-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:17:00 -0800
X-Gm-Features: Aa3M54ok61vrUZG0-zPqZjv7vzkn1FqbfAKwTe1vK4tMr5U1kjrmdnaFNZr33dU
Message-ID: <CAC0gqY6TGavF34DOXcN=aEruRKak6juW-3w2w20rEBpeEUcWnA@mail.gmail.com>
Subject: Re: [PATCH v8 18/42] drm/vkms: Introduce configfs for plane rotation
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>,
 =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>,
 Nick Desaulniers <ndesaulniers@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Kory Maincent <kory.maincent@bootlin.com>, 
 sebastian.wick@redhat.com, victoria@system76.com, 
 thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Louis,

On Fri, Dec 18, 2026 at 19:28:07 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	ret = kstrtouint(page, 0, &val);

Because base 0 accepts leading-zero octal (for instance, `"010"` -> 8)
while Documentation/ABI/testing/configfs-vkms says decimal or 0x hex, it
is worth either mentioning base 0 in the ABI doc or handling decimal vs
`0x` explicitly. Also, configfs-vkms documents decimal read-back for
`supported_rotations` and could state the same for `default_rotation`.

Nit: the `*_show()` callbacks here (and in patches 20, 22, 27, 30, 34, 36,
40, 42) use `sprintf()`, while the v4 changelog mentions `sysfs_emit()`.

Thanks,
Mark
