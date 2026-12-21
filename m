Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B2BE606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNSHX8Np
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C4F310EDE1;
	Mon, 21 Dec 2026 08:36:21 +0000 (UTC)
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com
 [209.85.219.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E5E110E11D
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:19:49 +0000 (UTC)
Received: by mail-qv1-f48.google.com with SMTP id
 6a1803df08f44-921d2f3d65dso38111036d6.2
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 17:19:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797815988; x=1798420788; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=cl6ZQAaDTCxllXI2GCc8Yn4LZEZ0VmDjSuNHAe0/ils=;
 b=rNSHX8Npjx8uDUdiWA1yLYi6P+UkR9vhbPhgmE/+f/NGpByIyqjCknJTGXwQXHVKrY
 zYZUrZCKXkGE2V6tt/ICUHyyCaJhaa0w7XNJjlGaj/YDSp3mTjIKzsKzMGMvOCUVi724
 xQkH9H9NN9CYlcwOfmyRudmHfxr91a/zL/SUm+Xs2NCPYUem/LVsvAeB7PQbOutyuSfT
 md0ORwGy1xh5LvAQx65QsZWQsfbd7Uvpn3LNEtvyED7bDpJOWLl4UvowfpP45G9WQT+V
 QqRrw5mMvSBcKJZ/Yxf6yICBTsoWC00v6niHuxXkiD68jvPCliAhxcv803C42itokuIy
 aOHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797815988; x=1798420788;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cl6ZQAaDTCxllXI2GCc8Yn4LZEZ0VmDjSuNHAe0/ils=;
 b=AlJ/H6fTyC60X6QMfaKazk1UkWEy8246sNbPZd0sjKKXD+fqY6lhknlmSq1ueyLjIS
 TdFV3x3N9kZf0uPoUH9wVLJ3TTFpJXV0HlX84edwwW4YQaPJS/7FV5+YF8c41Sqf2q7b
 f9CDZLtUbWtdkEI11wWDw3AH7l94hMcw7lZUSY2mqhfwvHWXDbuMq/VJbJjUBd2U7NfM
 baMI7MancsDRYoWEk7oJ0EYxYLnPAaw96H5t8Hsk92q8QEWXAg7w4Sa7s6cTqtkjpktU
 x7lsrUCX0SN0VoT0QPYViQTVu0wi9ClBmaS6Abc4b5MbiWnw2y5+rmUmtB5URL3YImh3
 jo2Q==
X-Gm-Message-State: AB4q+uHQTzHwuFk8qQTPPauRlCgP980OO7OBwMdZLek2FxRlv1UxPuPk
 vfBB9Rzy8152qffy1PEBFVwttJoUbIIxPJu4HAvIt+Q+j4UkvrYWz5os
X-Gm-Gg: AZFdTZdPpDpK5rSbIoDoj3TntjgxMGA4WrxXMcBKeQA8otEZ/uTJ9TaNqHAY5Usm2/J
 zfcNaSjtDmTN/XokWQK5eG79LeI907MMSLldP681pbYQF7ZeE71FI96+YeWUPNHum2VwPxhMhpb
 bWwP8tU5Lqgdg+aMd3j03TL2+RJxYoHujVoYEKDhdd0vRlhSviaX35O009XVSSc7URfiPQEi644
 Tzq5FmdPfV8c2igXLxRtM1esfYrqOv89+kUEab73opVWzqAb7+ssqaLYp8Afvb59gSFzFQvnks3
 6HKojkhTf5VyvWW833nnuHNqNyZPhaJoO8gea4EZgebv4fmJmdH5ZkJbX/HrtxjfuCFQ6Hx9k5n
 /frHj5rvWLMVSc0tf4EtZv2U41/ccfV4N6/yErwnGb9LKr9XpTOYJfSklV3mTmpFB0zcB4dWAlD
 jWHSLKBRMOcaSHx7DqmT4vZZKkfdGuPsa6nVH6pDyT6FhrgiFVWKPU6VyPxQXFMhei9TcQ9zgZk
 QAr3KBGufkRAoaXaUI4tlh7prT30og0tvZzeIk+apEsnGn+vk+J0zDWB6S/KAjTSlyroJR36uah
 TRJSAlshbCeGaAue9lx0x1vP+zOnBDPpBG62ua7m/n7JJsdGE+oNYngiQVei3NJaYwL9GWGeeHl
 7F8L5WOAhGvwSwK+aw2yp9QeCDHHPZg==
X-Received: by 2002:a05:6214:3f87:b0:921:ddb3:ac07 with SMTP id
 6a1803df08f44-9246ed9ceadmr104398406d6.38.1797815988589; 
 Sun, 20 Dec 2026 17:19:48 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu.
 [128.210.106.74]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92484c67a98sm22431426d6.43.2026.12.20.17.19.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 17:19:48 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org,
	Yifei Gao <gyf161023@gmail.com>
Subject: [PATCH 0/2] drm/bridge: dw-hdmi: Fix two races on shared state
Date: Mon, 21 Dec 2026 01:19:19 +0000
Message-ID: <20261221011924.20107-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 08:36:09 +0000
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

Patch 1 serializes the mc_clkdis read-modify-write between the audio
and video paths. Patch 2 keeps atomic_check from overwriting the bus
formats used by the active configuration. The patches are
independent.

Found by static analysis and checked against the source. All patches
are compile-tested only.

  drm/bridge: dw-hdmi: Serialize mc_clkdis updates with audio_lock
  drm/bridge: dw-hdmi: Latch bus formats in atomic_enable
