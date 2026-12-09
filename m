Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E697606A32F
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 14:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rzjdXhEl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A98721122EB;
	Wed,  9 Dec 2026 14:19:52 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B7151122EB
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 14:19:46 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bba5e17728so6655145e9.2
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 06:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796825985; x=1797430785; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rGvQdOOIzhybA+y5B4Q5/bvPPojV8Mfnrh/Y40E16/c=;
 b=rzjdXhElkXzbBiS7rg/nSi6yXSddJccsREBT0CDR45ISf1JHjm9MybeaJP/116Q7oF
 SVQWqRjI9y2VK81Sr/ERRDIBQDNrMOiKBzIDfKDXO6Os9xg8qYdjpF365X/Yaxaz20UR
 aaZxagWeeC2ksyBZ32SNrNZZAwR/ZiJLFzgXVhSf9JX8qUdu/7e7k2aR6EoRnFvpd9nP
 yHxTbaKGB8msGiO5cm7P49p50gzDw1hjBXwtXdjKp/v1KHDK64mzrfCp0aSZFVWXW0QR
 B9Z3xyzQxrtBxXp/t5RTBV7uIp36dcucWj4CxDD7Z8+7eVJShCeLhsyjI2I150+wa7o5
 TOTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796825985; x=1797430785;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rGvQdOOIzhybA+y5B4Q5/bvPPojV8Mfnrh/Y40E16/c=;
 b=xH2aJk0wpbmtNvVq9xzggbEgHt5H8y5zgAIlXT2wfVSWUv7lxdDqJ1lTq+uilW/v5G
 F+x0YS17VsH+vG8tuVzY8qGTbg18Sv3X0JYcNXXOwUFB6U1/KXDuci4oIVBXag43LEsc
 XUzVjH7+sYHMnUKq4lJejNs2dNZifaQCNK4kXmn1/M2emB0ThT6FrYuaXxvD3PtZaOEO
 hXc335w4JWMpqFC6qIGqqlII8gyh/1jujbxTQP4QFpJdEb0sXT2VLd9yD0g04kj0AGyy
 1uNj7pPTHvWcbnGyxVMOqsqrBJt8NvZ7QqylTFPwxBmpaxMgclePUzXtpLSx3L4uQqak
 KwFw==
X-Gm-Message-State: APuU4Z+qlrTPVNlmyUUBZMDE6G4xia99GxMmd7Lkzr92LwnNoyFHE4ND
 C9vIqbQi4tvT38ctKaW1Spss19skqVonJgYCHMtyOhdiNPZAr+w1pzdy
X-Gm-Gg: AZFdTZchQqUE0iQ4Qh4BguDm8Pfxu9O/mwnXfTnwv7yDp1Bv4oGFDDx071LhFTmPMjl
 I79MIHq6g0xd4f6s8YMacMjIMnbwueetPokNA7We/mRdJlBP20aiT0GxAC0wLS0cJ2WlU9oxH4T
 Kn2ufWUQfA/bgOSM958UQ4WttFPzcHBQfFw+rcXNMBxBipgkROIRVi8vmWCBmUuN7Sr/BnS1Mt+
 PdSgLygdnzE/7Z2w67KQhqm2mKq9gEKGuRtpk6PkDZ1pXIjMWGYQ3HsEGCksOZuCF+8TOeac0Hl
 Er9hovYPwODQVg9xxa9rH2CxyL1pUealCLX4NhbRrRtIqR4RfBT6KBGOunoAawYpPWKd0Yl/abm
 CGoqPx/iMoDmXjo3OYruWJJk451Za7gwd/ULbFF8sgHjfPhhwyeZzXU5sLqo1nV+gJl1M6xCspB
 SR/6GnxTUlABoNqPmXeZimm0+YvpkU3XqXvhU4zhKiiFNMm+UysnQJXc/w2QaYMGWHqv2NhT3PR
 6ULGjko6Emw/dgnWIJgwFYJ3N/T2r3Vb0WQy91D3DRFWA51XtBEXKhv+yGpR69BDSiDt8lj90St
 y0R2jJkTNhCqYWRdhs7xcy/iW+RHoks9TJad
X-Received: by 2002:a05:600c:4747:b0:4bb:6d61:af7c with SMTP id
 5b1f17b1804b1-4bc0ed3e106mr63890095e9.35.1796825984751; 
 Wed, 09 Dec 2026 06:19:44 -0800 (PST)
Received: from [10.185.59.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11d10704sm37833945e9.15.2026.12.09.06.19.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 06:19:44 -0800 (PST)
Message-ID: <a79a3c54-8a35-422e-82f2-38d41267927e@gmail.com>
Date: Wed, 9 Dec 2026 15:19:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/vkms: widen the packed pixel offset to size_t
To: Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, =?UTF-8?Q?Ma=C3=ADra_Canal?=
 <mairacanal@riseup.net>, =?UTF-8?B?Sm9zw6kgRXhww7NzaXRv?=
 <jose.exposito89@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261207084914.8120-1-oaroraetimis@gmail.com>
 <20261207090522.12675-1-oaroraetimis@gmail.com>
 <bbb4ca0b-76a0-4cd4-b154-816699ea4738@bootlin.com>
Content-Language: en-US
From: Oarora Etimis <oaroraetimis@gmail.com>
In-Reply-To: <bbb4ca0b-76a0-4cd4-b154-816699ea4738@bootlin.com>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Louis,

> What kind of screen are you trying to emulate? That is a 32k*16k buffer
> using argb8888 :)
> 
Hehe, nothing that big 🙂 32kx16k is exactly where int runs out (one
more row and it goes negative), and vkms stops at 8192x8192 anyway.

It's just type alignment: drm-core keeps pitch and offset as unsigned
int byte counts, and int is narrower than that -- so size_t.

No giant screen, promise :)
May
