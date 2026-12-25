Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C40AC606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 00:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s5y4AYD3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF50210E1A7;
	Sat, 26 Dec 2026 00:00:05 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F12E10E1A7
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 00:00:00 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bdd71a0288so20258945e9.1
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 16:00:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798243198; x=1798847998; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1NWkBswwtCcpJvX1De3++xnr/a7RGlxVwKNFiocCTSI=;
 b=s5y4AYD3m//sUAhVIwxtKNTB0gsgte/7IR/liDWDAmR984p+yRT37g+KZyJApwoy3+
 vifGcJ3xIZ+SFywN7elOGGysfxJSrWCMFIl2ZLMBQrsjVC1HiEzc3e6e2H2QcxXcit6d
 FKHnrXnI530mIvX94+dtQn0smrvC2sGsfwY8GT7+j+h6YwIk/khv24J86DRD0V1ZQ9Os
 SqZavwXsnt+6IBSJhSCLc5TINltksyGxGQVhWUHCuuZbh5seBCjjE+gqcqbNUqXqMibd
 LsmxOJhmNYutKxb8PqU4SQHtqQb+VkCaPl3Dnmb+Ai2Qhnl29c559Ts4cSQ/laasvnsQ
 zZQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798243198; x=1798847998;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1NWkBswwtCcpJvX1De3++xnr/a7RGlxVwKNFiocCTSI=;
 b=S2WRV+INOpl0bUV7N4DlJfpIkT6wTHCPywt1ULi+vK9hPHzf/sCLviEkXDOEESBbZo
 mSq3Nw9sc4p385TDQaChFySpcyXXaA/MsiZht1SCPpGLJQGemFR1CSHqDY7jrZS9neS4
 L9iUsrsoEX9UxzoOepAFuUfWf9+s23xDVpqBF21TrJcwdRyS4qldaCFpg4DW8vFwZsFb
 qL6xvLfoohtafigIUL3IQCCrz1LzKT0mA1N3XEh15DGB95GlKBz/Ll4q82+TrYMVPRF4
 J5g9TpvcBChf3YYyCvOkDD5UF4qBQpnq405cD9yXo1wMBsVZmhHr5duDJ6JI3S4gPzL6
 SM2A==
X-Forwarded-Encrypted: i=1;
 AL+hErH+z45Qh7GpEP3Mkar/0QQnhyFCzQAWUCRjaqPZ0piaTUwQC7hQWR7aHu7PuObvanDGpo2pF9wEYyQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEqSp7nMP9WQWRgKGHGFafYPSBEnKDYV02it6VIcoucIBGX1HvG
 E1fo+sMz2Q29sYycbAtsnsqK0EL3eVM7KZ0o+CjZKZfDcCk2e22wD7M=
X-Gm-Gg: AZFdTZdKvAu+Lyln/sQywsUu9UUMFh26En7UrVzytFWNH/+WAkh0D9KQY/gUxiFK00I
 liYXHLsKgckKVUuzVzcZecQsrarVZVUebkHw77qhYOFlSMUgRgrFwZ6zPa0z4Dn+emkAZ27LLV2
 CYgkncUNvo4e1D5rRj6BJFHjNLbeNcSUYvjTZb4eb7Ga2IWmF57Hg9nrAlFSey9wD0nGQY9C1t4
 tB9wn3bdQ23xBaDVEDWj8ujC6Ozq6NEWVpG7bSkdiVbaSUU+KhpdBFBY1ayGTUBotOCB+gWf+en
 PU7je7ZfGShKfLWLA/bSq1+aH51/C5B90GFBAbOS5bp4BrGbm62pPcH4Fo9lVMf0hVL7ziIsxRK
 hWt5i7MLp29ShfFaMBlt1+TxTM/+xCQfYNfc/aUcaKZUv4Oge9GznYVZgOsv0WTOhfiQmi0hPxZ
 GjC7h+A1M+FAvMT4LDyjS7TISdG89Gkic44B69i1mQlPzK4prFDL/7jDqajtXN+0Hopj7LTIWRc
 2ZC3nYrztFMtwbR/h96aj8wpc4OiWfR+soeevZGXbC6KMNf/vtCedFCsVzlOKrJt82AhBh/UFYU
 9Inr9Mzdp5qcjsX9WxkYkllOxTU0mPp+YEb370zf6TOcPHV6kD517YmMT4NxldCj2EsoL4zrQFh
 iKKvcL8xL+5cH9IFgew==
X-Received: by 2002:a05:6000:200c:b0:4ef:ecf4:f6d4 with SMTP id
 ffacd0b85a97d-4effe8b98camr26267873f8f.7.1798243198478; 
 Fri, 25 Dec 2026 15:59:58 -0800 (PST)
Received: from gm-5411 ([193.207.99.255]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efd74898d5sm38203548f8f.25.2026.12.25.15.59.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 15:59:57 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: 26rote@gmail.com
Cc: Laurent.pinchart@ideasonboard.com, airlied@gmail.com,
 andrzej.hajda@intel.com, dri-devel@lists.freedesktop.org,
 jernej.skrabec@gmail.com, jonas@kwiboo.se, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, luca.ceresoli@bootlin.com, lumag@kernel.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 neil.armstrong@linaro.org, rfoss@kernel.org, simona@ffwll.ch,
 tzimmermann@suse.de, yongxing.mou@oss.qualcomm.com
Subject: Re: [PATCH] drm/bridge: aux-hpd-bridge: replay last HPD status on
 hpd_enable
Date: Sat, 26 Dec 2026 00:59:53 +0100
Message-ID: <20261225235953.24982-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261129232930.353-1-26rote@gmail.com>
References: <20261129232930.353-1-26rote@gmail.com>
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

Hi Yongxing, Joonhoe,

We ran into the same issue on a QCS6490 board when cold-booting with a
USB-C DisplayPort monitor already plugged in.

One thing we noticed while testing a fix locally is that caching
last_status in struct drm_aux_hpd_bridge_data still leaves a window
where the initial event can be lost. Because drm_aux_hpd_bridge_data is
only allocated in drm_aux_hpd_bridge_probe(), if pmic_glink_altmode
fires drm_aux_hpd_bridge_notify() before the aux_hpd_bridge driver
probes, auxiliary_get_drvdata(adev) is still NULL and the notification
is dropped on the early return.

Putting the cached status and lock in a small wrapper around struct
auxiliary_device (allocated in devm_drm_dp_hpd_bridge_alloc()) avoids
that and also gives a single mutex to serialize notify against the
replay work and hpd_disable.

Yongxing, are you still planning to send a v2? If you don't have time at
the moment, I'd be happy to send a v2 with your Co-developed-by.

Thanks,
Gianfranco
