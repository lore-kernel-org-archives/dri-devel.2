Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB4B606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DzVoo37D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 51D6010EA82;
	Sat,  2 Jan 2027 10:48:11 +0000 (UTC)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com
 [74.125.82.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF87910E2CE
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 09:40:48 +0000 (UTC)
Received: by mail-dy1-f173.google.com with SMTP id
 5a478bee46e88-3282db206d3so15466559eec.0
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 01:40:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798796448; x=1799401248; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Y4Aty4m4WOTugRorg8kmNzqSv/saIrDvSQXZRHL+oJ0=;
 b=DzVoo37DbCV+vWYTgatJK6KIbgSY/6/PeuCT6WYcGT1S6lDDgd/JzzcUVDV0TaKXRg
 CObafPiUTYzLW1oFp5g+kTm5YWKPNjvK3tPxBxSgrxBhGCA03abliWiGK1vFPCFByK8t
 iXeYilYFkWYI0eMMFNcK2erOBpxGi+Y/dIwh2q1XSEgMhgWqkOtYMfqp2Vt7NRtfUYlc
 yJs8t9A24s7fz1ttKIiHKqvbHFT58fq4Txr2kqjoTquGt2OKx+1HANS1m4Akm4w7Erdh
 DXNM0tSBEG/ExV9LJJ+/S2QSiis0hZ3twZgbFqJx4pFa4W2dvUs+jkE9ppsBB2ajAeCk
 /VdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798796448; x=1799401248;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Y4Aty4m4WOTugRorg8kmNzqSv/saIrDvSQXZRHL+oJ0=;
 b=zijGLGKdJYM6vmRAq6GALQZ59I0oVl+MKJkqhsNeMl4Cdffg6EF+oA0nx0UOxOv108
 pBTn8WsAapUrP4J+ydwBnrq/930mmSHWP3QXgXkoD3LYx1ljVSn9wTb3eKzuU0Hqk8of
 yDsD87sWVTJr81OPZaoF3QjmJpDmbcWGHrYyd2VLmGDq1vRY3q0VUgR67eMGcTA0pMLf
 yCIKsLI2nacOg6T+UzzoIBp88CjGwF2tHZ9oq3CmCUPitr8GIkjAhFQ8nztu+UWBOr9X
 EXXC9gcxQ5DrwJmBhtiW/cM5zfNHzrohxyIiYpR9pNyyYbMqKdSIBHUPHd7cO5lClQoD
 LIMg==
X-Forwarded-Encrypted: i=1;
 AL+hErHSthQqH83bjMTcJ0h4mVxUBu6mGm01pppsjjLrKa+Fglxof56Of/pKh0wM5RI7N1r3EfJ4mMnk2oo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFFB9CMbbXU/HdlW9qvFelokaUQU7qxXbyafnPB/XABRzaaEyIc
 9Kgdh51wuI1haL83wU6qqauBprzmeOLOPV/NPjcYMVfj9PN82iYPOe7e
X-Gm-Gg: AZFdTZfDbzqMYKylk7GV7VAa16cykgdMnYOAUA6vEUkUwkWsRVG7Fjwh9TJy5mY+SFe
 zrTQzmM0h/8MxyKU3V+gjuXH6dJS9lYkULoDlpRwzwCj2jEovQA2H5XitKUyNZQDsIqVqM+GUEC
 qO4yZdkfKBu1qCR/43fD1zSK+Wq9cvXx6tCb863M8S9QFJSerNHqRkBA93RkxFVT387w4zPViZ6
 Rm2F0v/pUe7wG5emOSfRjlqOWdVVIbzNnoyAYcghzdpckil3qcaMNA31UboKZN86Kxzi7o0+TDW
 rhoRFZF/+p/On5kmcju4k1DZ6nD/MxeInNoIk5nBY+nSUIt4/JwSoglxBoEWaMJx/bWf4kD9YGI
 vBypccIMHcpX0FiNNtbtq6wN1L3qhk/rd88FAd2BGC86V2S2tJQZE8K9Y7jVViOcVyKU7B8+n3b
 VtSDgZlkKCe9hNdxwXwDKBq6jWzv5UL2mrYa9C9M9QM2acSUJItGNsBDWUBHWJtP7FdInKw4wlM
 YkGA/zKdSHgXE8T+yivg2GP2ZaOz1j7SFntHvdX5yJa9jSt9awqd05vyOIxINdMYKqOrgvv0gkm
 VhorjZU6+ymYz/Df2XDNto/pY0iie5zAJZ2NqqqV+LiJYXtFasZCtifFUz1rH4Z9L9DyeDz4+oy
 mHL0=
X-Received: by 2002:a05:7300:538c:b0:38d:9c17:f085 with SMTP id
 5a478bee46e88-38d9c17f51amr3843135eec.26.1798796447921; 
 Fri, 01 Jan 2027 01:40:47 -0800 (PST)
Received: from sinistersix ([2402:a00:163:2ce9:e956:f84a:5439:4d87])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d3eff0d06sm55086573eec.17.2027.01.01.01.40.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 01:40:47 -0800 (PST)
From: Shail Parmar <shailparmar26@gmail.com>
To: andy.yan@rock-chips.com,
	sebastian.reichel@collabora.com
Cc: Sandy Huang <hjc@rock-chips.com>,
 =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>,
 Daniel Stone <daniels@collabora.com>, Alexey Charkov <alchark@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, kernel@collabora.com
Subject: Re: [PATCH RFC v2] drm/rockchip: vop2: Add clock rate mode check
Date: Fri,  1 Jan 2027 15:10:16 +0530
Message-ID: <20270101094016.590344-1-shailparmar26@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20260409-vop2-clk-rate-check-v2-1-b207cfc427d7@collabora.com>
References: <20260409-vop2-clk-rate-check-v2-1-b207cfc427d7@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:57 +0000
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andy and Sebastian,

Thank you for the clarification.

I went through the RK3588 TRM V1.0, Part 2, particularly Sections 7.3.1,
7.3.6 and 7.6.1.7.

My understanding is that we need to distinguish the logical pixel rate
from the physical VOP DCLK. In dual channel MIPI operation, the hardware
clock relationships account for pixel parallelism, allowing the physical
DCLK to remain within its specified limit even when the logical pixel
rate is higher.

On my RK3588 setup running the Rockchip 6.1.75 BSP kernel, I tested
640×240 at 2000 FPS using dual channel MIPI DSI (left/right split).
To enable this mode, I temporarily relaxed the pixel rate check in
the VOP2 driver.

The logical pixel clock was 396 MHz, while the physical VP3 DCLK was
198 MHz. Both MIPI interfaces ran at the expected clock rate, and
both FPGA receivers passed the payload and framing checks during a
continuous 15 minute data transfer test.

One point I would appreciate clarification on is the VP3 specification
in Section 7.3.6, which lists a maximum pixel rate of 200M.

Does this 200M figure represent the maximum physical DCLK, or is it also
intended to constrain the aggregate logical pixel rate in dual channel
operation?

Thanks for your time.

Best regards,
Shail Parmar
