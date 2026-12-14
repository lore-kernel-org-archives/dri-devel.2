Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4803606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAxBGwnc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B1FA10EAD9;
	Mon, 14 Dec 2026 14:34:13 +0000 (UTC)
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com
 [209.85.208.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 172D110EAD9
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:34:07 +0000 (UTC)
Received: by mail-lj1-f182.google.com with SMTP id
 38308e7fff4ca-3b4f6cc712fso15297521fa.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797258845; x=1797863645; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ul/Xo2BmkRLiWZlmLv1RlC0QmQwnvmyq6gZosn5RGmA=;
 b=qAxBGwnceBaYrXrL1owCcIa9+k4F08mKh8CldA/P9e/tILzrmXVI6NPbSXW/+z2dDj
 iIW0sIeevOOCZYDrnC2UcW+vHVX8I2PQ/lvLf02UxtA9kQaknMFy+shKjfcLCihfXHh2
 wqIDbcGOpVOObhTpxI3irNqbMU6YRQOIu8cI4bL1oXKaBsFm6HGv1WSWR5rbsEUh8rto
 WRJHsRA9t6ep6kkQ/y0hEFtBdTprMYxO0a67G69NnGK+Ra7MQ3WXRbH2CzSVrxeG5ZyU
 R+tWZycqMaD2qv4A5ee2bIWZHBKr318OASBJb8I1dgZJEZYugqNpSYTHGT/HyposHDjs
 7dCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797258845; x=1797863645;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ul/Xo2BmkRLiWZlmLv1RlC0QmQwnvmyq6gZosn5RGmA=;
 b=KSy0tA35Eiha3So14Mbe44uoTI1khmSZvcykCTqXfKPnpPX2NebX5KwQ6DErVqJO10
 ZiGzIjvU3MjvUK4Hb29R8aKkZ7JxPWzNqRcQod1Fu/x8ibSxXGp2JGCS9gqycWT/eYxn
 DlqWBVZqSGWdvInHrdTXIq5/aKkDgfUT1a36DOBmRYHrir0LFnzNOin9gQeiHOrLY03k
 sHnCejt43KwYJPoH/ap84Jr8Xrv7bqoVE4N+c9LuWtqUfB9hNwvCvQ+jLrNxY3EE39Ro
 zFb/K7MpxfhpM/Xt7MdNTrA/EECk5ko5CKAb2WTVJvGMOU/Z/MURGC9BzgE+KQBOKe+9
 L03Q==
X-Forwarded-Encrypted: i=1;
 AL+hErE2Eyee7sGcQ6vAWfq98FG3GT3VIxtRUCh2QDhUgdZjEYp3/HCpjqrQjXjHZRikuGgQ2nentoAcXPs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGPIp3ohzIeL35e/GUMBcN0MxljDY0NzCHPaOar/aoM5AH2T9hS
 cJPYGlHbT0aU3U7a+m1YUf3CtENb9VoEkwStGs+ZkHPR9e784ihk83Tv
X-Gm-Gg: AZFdTZfk+mqppjv0aUo1Rx2F8y/SgNp8ERkZdh/S1na1DHitdhnr/d3MVRg++quQ59e
 vs2lLMkl0LRCIRRbUr4akWFU31IV+DHUlYrFyKHQB5/nhlScR5u4+wRBUrwc+KGrFRGUf3xYzhx
 FOIgp3htHqVVBvhvowRFZ2JoGvudty8vh6wQLNvPncL5WmtJ/EAea0y23cbzeZ9wAHFctCpse8a
 TmBHfYTSgj3QhUWoLR+4eso2daShg/nqSczMAkkRG3lCenxLloM3cQMURizI8bx4IT0jjDEgZRU
 Ml3T9n/0uRLrJsbOjauzPXV79cI3bRYXoa/Qg1kYkmBjYr/md2RlO9roLSyziRjQfZYmiyeVea8
 dbkV/dtmqJpyAO9IGGk6/kfT5l6gTqOdX3Msv8+ZmN6XFIXKcyBUNQREXUp1bI3jw8vUNdh66re
 UgqKT21ZBF8lwBCxyKPrpP0bGeNTAFFQlLliNF6eY6otWiLQ5zoQs6mMqWcf8FRPPmMr7GKt6dC
 i1Dxuiu4/GhP2it0FXcLI/HaWn0+ye52H34nLIKD6zfQZpNsRvjn/StdFpZYbX+h1aAn/naSD/n
 2FBnfxRsxkdyW+16uzMqXqfp4PaE8qpY47m/cj0Bj5lbR4W9S77GWhUfCf2b0nUZE4z3mVsVmjp
 OV96/Koha+6n1HSIT/Bvmg0vTUwnFmXZxiLlX/upih4BJsxob6c7fRE+zDVBVWHoAtPdyc4ytua
 4GuzfeCk/Lnv5Jw58vlrqxYW37nmaWK7lGWBTwErPpIfcQ6DS4uTOiLuYn9qPfoMKbXTjeBgtSJ
 Q==
X-Received: by 2002:a05:6512:1391:b0:5c3:5fb0:8511 with SMTP id
 2adb3069b0e04-5c51897d39emr1701366e87.60.1797258844801; 
 Mon, 14 Dec 2026 06:34:04 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51af89b67sm1464436e87.21.2026.12.14.06.34.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 06:34:04 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Alexey Minnekhanov <alexeymin@minlexx.ru>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Sumit Semwal <sumits@kernel.org>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, phone-devel@vger.kernel.org
Subject: [PATCH 0/2] drm/panel: novatek-nt36672a: Add Tianma TL062FVMC32-01
Date: Mon, 14 Dec 2026 16:33:49 +0200
Message-ID: <20261214143351.94173-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Tianma TL062FVMC32-01, the panel of the Lenovo S5 Pro (SDM636),
to the nt36672a driver. Init and power-off sequences and timings come
from the vendor device tree.

Tested on the phone with the driver from this base built as a module for
a 7.3 kernel: the picture is right, and screen off/on cycles work with
no DSI errors.

On msm the panel needs Alexey's prepare_prev_first patch [1], like the
other panels of this driver. The series builds without it.

[1] https://lore.kernel.org/all/20261214-nt36672a-prepare-prev-first-v1-1-4d9a19fa9608@minlexx.ru/

Andrey Derkach (2):
  dt-bindings: display: novatek,nt36672a: Add Tianma TL062FVMC32-01
  drm/panel: novatek-nt36672a: Add Tianma panel for Lenovo S5 Pro

 .../display/panel/novatek,nt36672a.yaml       |   1 +
 .../gpu/drm/panel/panel-novatek-nt36672a.c    | 152 ++++++++++++++++++
 2 files changed, 153 insertions(+)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.53.0

