Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17253606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=apb8s00D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E6E6F112546;
	Wed, 16 Dec 2026 08:34:37 +0000 (UTC)
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com
 [74.125.82.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4FD2D10FD40
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:15:58 +0000 (UTC)
Received: by mail-dy1-f180.google.com with SMTP id
 5a478bee46e88-38a456f1491so956084eec.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:15:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797329757; cv=none;
 d=google.com; s=arc-20260327;
 b=IA/OgoGZaw7xXXNI5r3lH7ScHqDfpo/E6cHP6jlo5aLJG9tk93aVsbgDx8MPsVVD5J
 SOLLwCnroZW35dlzHYQDKuC8x/8NBIyY0CzHxGtj6km1eaMvoJRwrGcUAz2CmICYXbKm
 KZ2VKOsli3V44XsxEQbg3yMr8Cf7VqPRzKutE1+JhRCUoRimE78T7HqZb8qIc3ig9mXE
 /TM5mdZZ2pvOnVk8OaPW9HNH3rjFyMiUCxf81xfadCRVtlWtU2VkVLJmwhbFmdtkvvp3
 KVxTML00URP5eCkp44Bt50GF43klvQvVmtRdaj07/Orqt5RnAAKJ3Jh2Ez6oEveF5aHO
 3k/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=ETunhEPOqgcVneUw3H/yR6AEc385yRnn5oliIiVffgs=;
 fh=VyFhEhQ7j3qaPSe6EGZLbl/J/+SQ7ESJS3rRJLzBhw8=;
 b=YeAeL+ZYFdDNfTBtChermxCyhLkB+8O8xi0x0ubNGIYBfzvk5+m2tEuhTI2vEnF1bz
 GoyQ3Qal2Lz3Aj3p1gig/rKNwRGsXCsM7NChvHpMU8HoEbUDdU3gNv90hKeKqmew7hMN
 LFj657LGcXvdmgodcXVaMCQShsKxD+99IliQ1E+gMziljF3czRnhc4hm7tc/IzH4tyMD
 DVWqkf3uZeHUg1gNpZuwKVNtklSgq5GPYXldNB1H2STEk9XUjffgItZ9r5B+HMUKnjHf
 /S4bD+tWiZqDKF8JChn2kWHalFIZ+7s5ozWdXTbGUv10YIJ2rX6QaJOKG7vbH6LCpAf0
 Fcnw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797329757; x=1797934557; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ETunhEPOqgcVneUw3H/yR6AEc385yRnn5oliIiVffgs=;
 b=apb8s00Df0pIp4Or9bvabGBG9jg9FOtWhsjLptteD89sKypuuEqeO324l65y75F31K
 jWXLTRZ6OUEfoQ1JoHn/YK0+VVW+kBWIyr65t2fQ7eJS4UyhINwqdEAewcid7aoYkaUP
 /ZgjEJNglNGpydrx6uNMVHQrvQoqlhRzgf9Lm1Kt9MBXtT54s/pSNe6cPP1E8AVDBMRl
 UjtqLemU5rnBVbuoepm9oGRbOnTpNwbtCT0rZC44lkavWU2xvtklqKwuZLwSoOcunkyi
 8SJhjK4jWlvFe6bnzng5BzHxHTKZt7T+/fHk/1+kuz/pReXlGW6Olc7sw7Jdp8/2h/Ad
 KQmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797329757; x=1797934557;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ETunhEPOqgcVneUw3H/yR6AEc385yRnn5oliIiVffgs=;
 b=J1eBp0nL84ReCAdmjULW7e2ZdAEc1LJkl61psNyvTRiui+Zk7QF6uaA6RIZKdzn1Xo
 gr0ptKI8Ayim9f7WkLsavCvkWq6juDg1n+Uy6wOazKvVukEEowaw6MCy7QDWt/rt7PcW
 gF/60Nr95h9Fx0qBfwG6eur7XaYWtejR5bZYazicoMbMWzTZh4ttz9TpGp9W4wuXAgTj
 8p0gKe8IzRTSTfMFhE1P1zxtclxcM2kS4QcPM6yzp21b0xxPwlOi+eixkbVJ6X8EeSZx
 gxp4Rqvg1rvUnRia66+cCzyZM0BjbTSYksi17rTxURX/et4CqiznqiLwYFZ15JhhkdEn
 yw9g==
X-Forwarded-Encrypted: i=1;
 AL+hErGgBj7A/FAvAw+0BwBLIonNT8BuaQF9z0EjLfoabrWywoVo5r1nWpl8N/5K3OhOtcSWcaRwIBX5za8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEbnPuqJ/GkYMEWle10o7tCU00sK0PSbLNQhg4yeNIuqyTMcMSd
 D+/ZqYKFQgIXdGzP5rzd956SsjiUjar1nGJIZyufkyk4d4JyVak9O34Qx35WWq88tslJ9YLmbLM
 tyV8fDJTucBPtYLuXYuJZn/gKefk0F0E=
X-Gm-Gg: AZFdTZd168qFdym67gJP+c4rbyA9HP9er1BCGu/uWfzv2iUiltDDMHgNH9HqYuLzbN4
 X/IALNyVOh7IXVjf+ejxhIYfN4kfnD8j/T6oJkN7Ro7auo8m8XYJc8/MiScVioKh1N3TF9gdYL5
 kW3ugMh++mEvyL9srVYulB8yXO9f6Q+rOxMPMxJJi7M06eFAqCl3eIlIc1C7/9nGIUM8RJZXNjh
 q5Gyc+caH/07gG63kprpctvK3gxu7wRld/u+YnPw1gnHUpzIiDIt2jAmJWiHGJkLP9J2jyyBnLW
 jA52u75ig1uBLFTv2to/c+OCsWhRDoQyHhysKZO3W4GW5ZDSTm6YyOY1qvnVqzsEGiMLBg9AQsy
 rjyjkM4oNAxgs3OaorxplIMbwSlDFJ+BUhk01BWFcbKK+IJC1Aim24X1Qrjp+HjMW3mM=
X-Received: by 2002:a05:7300:8182:b0:387:49ca:50e5 with SMTP id
 5a478bee46e88-38a40ad6d11mr2438303eec.20.1797329757332; Tue, 15 Dec 2026
 02:15:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-mtk-drm-probe-order-v1-0-67d5723e5fba@gmail.com>
 <003Ve9X5HMqE_QwlbdSQu7CJg4BiNHisQpFIImsuC56JnYdPYm5_dbv3aKjXc6-GFAl1NQwmqyEiUCLSEdjR41R2NWI9CryyEaACcOEqcY8=@protonmail.com>
In-Reply-To: <003Ve9X5HMqE_QwlbdSQu7CJg4BiNHisQpFIImsuC56JnYdPYm5_dbv3aKjXc6-GFAl1NQwmqyEiUCLSEdjR41R2NWI9CryyEaACcOEqcY8=@protonmail.com>
From: karpacho o <karpacho8@gmail.com>
Date: Tue, 15 Dec 2026 13:15:46 +0300
X-Gm-Features: Aa3M54ojI3tOZQCbO8kcfLd26X8XtjlBogGdbHU_qI-xazH5t1St7GSUe0Y6OAI
Message-ID: <CADnuhziUd-xozvJ0tf0nRt4pSoi7SNvUAHxjsmBh7X6B8+Kntw@mail.gmail.com>
Subject: Re: [PATCH 0/2] drm/mediatek: Two fixes for the bind order
To: Roman Vivchar <rva333@protonmail.com>
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Rex-BC Chen <rex-bc.chen@mediatek.com>, dri-devel@lists.freedesktop.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 12:45, Roman Vivchar wrote:
> There's an active mt6768 effort [1] for more than a year, with initial
> support already on the list [2], and display support in the fork.
> Before sending any mt6768 patches, please coordinate with us instead
> of duplicating work.
>
> [1] https://github.com/mt6768-mainline
> [2] https://lore.kernel.org/linux-mediatek/20261126-6768-init-v1-0-abc364a2447e@protonmail.com/

Hi Roman,

Thanks for pointing this out. I wasn't aware of your series, and I
should have searched the list before writing "will come as a separate
series". I won't send MT6768 SoC patches on my own.

What I have is a port for one phone, the Samsung Galaxy A13 (SM-A137F),
booted by its stock LK, with the SoC parts written for that phone. I'd
rather build on your work: I'll try your series on the A13, and send
what this phone needs on top of it, after talking to you.

These two patches are about the drm/mediatek core, which is why I sent
them now. I'll answer the review points in the patch threads.

Best regards, Karp Arabachyan
