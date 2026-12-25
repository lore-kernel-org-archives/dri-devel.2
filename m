Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3703F606A320
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2ABxfc6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8FDBC10E89C;
	Fri, 25 Dec 2026 23:31:43 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC32810E89E
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:31:37 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so34900465e9.1
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 15:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798241496; x=1798846296; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=MSucLg+ToUyB+9Trip8JUcQn4Q/5xN0LRrQRnnVbyJ8=;
 b=A2ABxfc6L868zSxxf9l9E7GIHIsZEUv/Co1zvDRFfOdHP2uxYUbmNqnmfcIvsF+1zM
 Irc/fEvBloRpd2/6xTHfPZuo/7scbG8MLUhUtTqSR1BUFRTr315mWcwa6Xl20MFy8eV2
 wcPLXA7VT+rq5+7XTUJarSix0MR84YQ3y1RnhZJ19VjAcnb4jYJZ54gGHYay4PfXFWR/
 4TvXGZNC0KJ0XJm24i+ARWw16Y8O45MyXC7VU/zxgEa63a54c7e2Rj1p1087BuHlaruk
 bQkJLC5zciuU/L2ViZU8VKN5wAGRqK/eCsIy7d0qlcGjshbngRbPCOM2dah4zDQEp26Y
 B1lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798241496; x=1798846296;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MSucLg+ToUyB+9Trip8JUcQn4Q/5xN0LRrQRnnVbyJ8=;
 b=QSOHQsOiEyFIMlgbspV+lJ0wXpfEeJNr5zkgTze4lYVFmOvbjdr4B1a+Xgj+EV177S
 b8DmM13jxUUwDAGBNq7MNcM5GYacLOz1/Egu+fRnYbRRFMr5roA2KG3rAKvLjqG2X7Xp
 azK8GYcZypYHMyonohO8ocCzYzMXo5kSisflJ4gp+NGIl3s76zY875oh9qO5MpyKiGnC
 6yQvtfwoBfwt/A57EdiV7znhk6J580pSR8m17gtLWBNk2WPrdXs25Hjwu82xQEG803+6
 GvNrfippTl+iQkc+mWvaHqCICsXmZpbbADhg07HvCv4P2eAn1XGOMpzXaeZsd0mY82mS
 SOyA==
X-Forwarded-Encrypted: i=1;
 AL+hErFdRZTM8f01XYzOMVHokFeEQ2PTrX/kZDYSxIQiX7QwNh+p1QTsmRzu9mP/CrFvTwU4meR9xnDT5j8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEVypjC6NcMFrS+tFIB+W7eB6AxFt6JGIEk3ehP1hE7Q0TY0T4A
 4+ka196zjIlT/XEoXj9BUfAPUVYu+3gd8NM/PDnq+Kkd3p5xopCjH3Q=
X-Gm-Gg: AZFdTZecjAm1tE5/cUELsXmjDv/N0xEzYVMiM9H/8pbV2/++5u0aNBJsI9Ff3V6B0H0
 1457F2WPpz/vJ2Lg4jKFb8LyIJuL5GQv64JAd0LFZiggojD0z+dDfrp04o+/bg4F1xd3okSq3Up
 CgG0czT6W+0SxsafUFNWiy8GvKpKQ7+4UcwvZvo7630ycs3M7Sl71gpNUAlz1XmlHD87Xv/RqBt
 wSIxWqWPzFjmIlIIF3jlnB3ltMrbioHtDAB5YUa8Bxlbs6uZJfdlTRlQA6L/67b7WpJ+WpcMhKs
 xrXaL8FDVOnt7t+qwkEYPyDwQ02HJNV9ZSjD81l/lg41/EqJLtMJdASNb7DGovAjvtdGlMsTopY
 pcN1XQNqbZCSToEU2qWLrVYVi6qEQKSL8gnWRCyVQ2t+MpL6jvergGHlTXnjU2E/wuQzo9AGcYy
 Ai263abHBHFrhQJTxeihahL+wU5C05Mt5nPKLsbfTqnBAl/QEsXZojR3cvK6W82o7xFcVHTRNX7
 zHr0XSsEUkuzpY2Yv8y7kNPGYeytFwNqzrjaAYtB4ZnwM2/zypVwYxUobcMzTcn4iRWVS8e2YmQ
 36Z0+4JMtcgh8WPecSwA7fWH4bFgEefmCb2LkbaLV56ovogsm9VDWh1zuIOz4p456H5uzQztWBI
 3AhBPgjrgPll+0nUOvgbsh6xXrT80LBdNFxkvZT29
X-Received: by 2002:a05:600c:8b74:b0:4bc:2d6b:66d2 with SMTP id
 5b1f17b1804b1-4bdcf8914demr202244725e9.11.1798241496117; 
 Fri, 25 Dec 2026 15:31:36 -0800 (PST)
Received: from gm-5411 ([193.207.99.255]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a8f0sm435265315e9.12.2026.12.25.15.31.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 15:31:35 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
 Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Douglas Anderson <dianders@chromium.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 0/2] drm/msm/dp: support non-aux-bus eDP panels and bridges
Date: Sat, 26 Dec 2026 00:31:25 +0100
Message-ID: <20261225233127.23390-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently the MSM DP driver only puts a controller into eDP mode when an
aux-bus/panel child node is present in Device Tree, and still performs
an unconditional AUX DDC EDID read in the HPD path even when is_edp is
set.

On boards that connect a non-aux-bus eDP panel or an eDP-to-LVDS bridge
(such as nxp-ptn3460) to port@1, the controller is misconfigured as
external DisplayPort and overwrites the panel/bridge display_info in the
HPD path.

Patch 1 skips the HPD DDC EDID read and EDID-based sink request handling
for eDP outputs.
Patch 2 checks the downstream DT graph from port@1 during probe (walking
past transparent DRM_MODE_CONNECTOR_Unknown bridges such as the QMP
combo PHY drm_aux_bridge) so eDP panels and eDP-to-LVDS bridges without
an aux-bus node are properly detected as eDP.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

Gianfranco Mariotti (2):
  drm/msm/dp: skip DDC EDID read in HPD path for eDP
  drm/msm/dp: support eDP panels and bridges without aux-bus

 drivers/gpu/drm/msm/dp/dp_display.c | 159 +++++++++++++++++++++++-----
 1 file changed, 135 insertions(+), 24 deletions(-)


base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
-- 
2.50.1
