Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B6DB606A331
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 04:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qyV5YuCS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 748AB10E037;
	Sat, 19 Dec 2026 04:04:13 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B246710E037
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 04:04:07 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4eeb3dfef6fso151233f8f.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 20:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797653046; x=1798257846; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WwWvcMqTfH+cTbme8HohHqhGNkXOkFxSrKpw3YyrmEA=;
 b=qyV5YuCSzfaI1jpMqVX5gRaTC9p0xsbNiKcB8u53QjyNmgYP7Ib7hBZv0OLXuXGUdW
 r1A1TdMQbbOJ86pOynp9PbcKZJ1eJ2spBl7waw6UO7PDqz8P+HUmvKR6IcRk6zp2ZNJ4
 0fPlmpHcygIu2E1YaGqVuJIks5VLgyWE0QcP2eJmQ/x0P7TUgPXQ7S0sgDZAJ6RAsw4n
 lqSV6RBWpV/wsKXfdG5oicsRLOz/5bCEQ+Cf+iOmjQavl9Sj5ZsYVlX/xu5ciRDn6YUm
 7iQUuVMEBgdTy+cv7AiWWwoKofxjJpoQlY2EK4cJcjUaU/xrkRVDZXQaZw1xgQ8lNO/u
 LA8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797653046; x=1798257846;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WwWvcMqTfH+cTbme8HohHqhGNkXOkFxSrKpw3YyrmEA=;
 b=cgjxyrm+5QBdCC3EhYl9RMxn15EuxjphPqO1THleGjRscWmxKr957wI2BncVBmskRy
 SFrfI3JTS/H5mX4Bw7+lpA220gX5GZstLpen5l4rN3SMdEtox7lAIk0VYA2saDMP8Spe
 0fwAOAAjy3tSNqUfbcvi+NCQMoCpzjFxMNxhwVjhQyKpsk1ZSG+6rAd8Pt4kMSgbSx/K
 /aEwOfdlwbz9rYBm/kOJMO/FuwyF7tS/3RXAe5bPI3Lka0oBpCMOYqQguItPb8PSvid5
 tcaaD84Lj4vUABlPpygMTG0uhqytJrV3AlUzHZPVp1Wp1GLNN/OJ2YyT8Uft5e+OzZkN
 9g7Q==
X-Gm-Message-State: AB4q+uE6Kza55tRpWvXGsYLYz0r9Grz56xF/T6dVqbMkPvjJsUYvlVA/
 S3gHEG31ZSbKrbFRbeUSMl/enprOC0xIAYgKeKnU5BMXxv8EgWDLdLbX
X-Gm-Gg: AZFdTZePjelLWlD7gVOrmfwku12UxGfDW8a0EWRsm4gIKrBBN/VUmL2awTpdaYXGO/B
 1iGXASiVC0pfZUZJ+FecWOxJOlQd6CgRImMcXWKVj/rAEh99i0aKLM04wOeijtCDmocLYOII9AK
 0JYZRybpJKPZ6UePmXivAgPNSretQYpelhcVHQACIu9JXX7UQXxuYuXxq5rlNVcRPSCYkyAHuvg
 qbDZq3+9wEkGEdIGZcrr9/QUfFNec0zxAQk+iLGmkaWxtcgAgt5I/vXZwIsfnZX+LcSxyreyko9
 ge6CYRlWondaWuodGcHpCG72w+WCr+YkAEm7PfeXRYj5tO9m7uCh/4/T+7ZjtTkvoCEb9EbBJJB
 BCyvQTzT4sNsZOklNZ1OdVNOIV9bsn7zsBBcKxOKtIoMArhBLO/t8DkgX/m50CrUygqLW+JxSgK
 T2WSWtQbo/kpeXjjnKoHMo4SB5U2+JaUEr30zViXGfIaiUy/QvH6vkXC8PUGPrwvByw8yh7TpRv
 sM5RaNRNoFcBs5orsaZMunxm/eGOauabzZySY5/DKz/036B8XBLFC46aZn5CD6X/631FqpwqFup
 ols/K14xukFSimMhj9DRHgoSA7DnDLdm9QQw45q1sMTYzxvV1sc7ZlGgoY+CpcFkzRKGimRxy/Y
 bxtZQ
X-Received: by 2002:a05:600c:620a:b0:4bb:5f95:c014 with SMTP id
 5b1f17b1804b1-4bdb257f83emr4651155e9.19.1797653045679; 
 Fri, 18 Dec 2026 20:04:05 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eedde09e31sm1309351f8f.1.2026.12.18.20.04.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 20:04:05 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 =?utf-8?q?Jos=C3=A9_Exp=C3=B3sito?= <jose.exposito89@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Oarora Etimis <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Joel Winarske <joel.winarske@gmail.com>
In-Reply-To: <20261218-vkms-lock-scope-v2-1-3b7cfe30f337@gmail.com>
References: <20261218-vkms-lock-scope-v2-1-3b7cfe30f337@gmail.com>
Subject: Re: [PATCH v2] drm/vkms: fix CPU lockup when a commit spans two CRTCs
Message-Id: <179765304166.22342.198252049800504252.b4-ty@b4>
Date: Sat, 19 Dec 2026 05:04:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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


On Fri, 18 Dec 2026 14:26:06 +0100, Oarora Etimis wrote:
> Hold vkms_output->lock across event handling and the composer_state
> update in vkms_crtc_atomic_flush(), drop the now empty
> vkms_crtc_atomic_begin() hook, and keep event_lock under the output
> lock.  With two CRTCs in one commit this avoids the old begin/flush
> split re-enabling interrupts while the second output lock was held and
> deadlocking the vblank hrtimer.
> 
> [...]

Applied, thanks!

[1/1] drm/vkms: fix CPU lockup when a commit spans two CRTCs
      commit: 5fe591913550e288e3f19ef56d22f50481b397e8

Best regards,
-- 
Oarora Etimis <oaroraetimis@gmail.com>

