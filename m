Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F35C606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=JxqKuPXR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA08510F545;
	Mon, 21 Dec 2026 10:50:44 +0000 (UTC)
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com
 [209.85.208.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 646CE10F532
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 10:50:38 +0000 (UTC)
Received: by mail-ed1-f42.google.com with SMTP id
 4fb4d7f45d1cf-6c9883dbd62so5854596a12.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 02:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1797850237; x=1798455037; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=PQD7c52NaCrqQ+NhvYt83qkVkZD//aEYPcb1CZgTl40=;
 b=JxqKuPXRJB4I2GtYNSpMxVSQGb225Upu9zh/5pWnWr0pIiYUwahRHsnSjri8Tjw5Ag
 HBRZR2aGxo0mQVi0y3y5PswfEdXpF0Ev00vRFAxPskjI5qLB7Tl/djXekQCFfIsQCeVC
 UxZ0xgfqcd52jVrxUJg8q3Ip3XS0Oke6T0+mkJ54i+dEMCKJEYb59Rz3hNi9/4Kj+lwb
 8RPy8idgCCC33ML8tYjg+dStn/8a035ZiGSFoAXh+WYd51BQLJXVbe14eyT2ik2y/9hJ
 VVreZ8+N1x6ck2cuZmdrC2dAnuQ6oG4jDMiY1fF00w2x3S8f23/V+2f6Qx0i4JW4GfJt
 wEFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797850237; x=1798455037;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=PQD7c52NaCrqQ+NhvYt83qkVkZD//aEYPcb1CZgTl40=;
 b=vsRcp+jnQ4SdPDP/Jh1+HcIEWxAdgBOzKXs2TN+i25rrFQNBRrjcMf+IMGgPbYRvQe
 dwHsoMkOnGsTNmFmUdWrUAH1VlLfSSzsH4UcxWiUalE7KDVwrVe5U3KNgn98y7uAFD5w
 sRxcL55Yw/0/hK/drUexjbSuGA4z76G7ZqchrVLzWYBqw3mwqCoy2/5yoCvWrDcee3xF
 h6mevwj75yKB/gKz6+uCmjrlVJlW+5et616Aq0OVY6iM7ksxfq8Y/Hmbfo9AlYY+Ooo3
 nKzd/C05aHyOX41OctyBgWfB9sUwENVZsYhx6dkZI60hsD2oFsv+xKfL31FfmtSVWb3o
 qShQ==
X-Gm-Message-State: AB4q+uHKaKl3MK4DbnID5trrSCmZ+CTtCGblgR4yFI2Pc+Jv65TaNhso
 t81tKrB5anR3bpUYI4Wc1JumvjO9wBNDAqF2UO/tbZp/3l4Lb9Olp8NjSaV9Nkyutb8=
X-Gm-Gg: AZFdTZfe9qMmxBBvfTZW3gqg7HV8wpvZzwei3FV+rMJkzFoZJpB6n7DeRhL+gi4E4Ya
 IeRPtc5zhOUgY+eT9W0jUsDCHcibry4hBG5Qk2ITmtxXSPSDWCGJUxvf5kbjkpeWaeNCDvh7X1Q
 5HvzbRomxFlyMeucYifGIYb2Ob2jPH2YKVHgDPYBe5qhT3Cawt2hqNwp8UWo5D7KAhPDTDwAP7O
 216aplcGTwlTle8sTxYdmeyYPakB6yPWoNh9WXA/b138+41VQMwDdgkUFMM5cptWl/HzMwJD0LY
 xQj74rhU98FXezmBZL5u8p5pGXAP6Wq7GmgdYDU0DIuShvnir+JmWvnwmWtvUAwSbQIUrlhHcmx
 BMyQMJEvXD8A9PCCylK7oydwj4FjMgMXXFqeWCcX5mfIIK7Xt46W5BpT48Fzra5oG4F4XBptxaY
 qeyv2teN3VCApk/z87E7eEiWSY85jSqnpkcIIhZGhsBQ6+WhtXHAF6JT4ur9azev59++2WADDw6
 V25Be7ueZl7cmDat6mtEMDNeQ+ZcjKURjgECgWIbZKaM7fX7tW2Oi2LCtjF5EqGP4U5bqUstpPO
 wITBDYU2LZHp3izhZoNi5PMmZRI+5hgMzivXJO5HeO8L68gancRUtNRjPSpiJpN3PwASGVYmbYl
 qB+oZWCgh3VQr+mvpbsUpcjW6A6xuTxBWnFr1/5rPKkkcKoNQxfXPPg==
X-Received: by 2002:a05:6402:42c5:b0:6d0:6dbe:d960 with SMTP id
 4fb4d7f45d1cf-6d06dbedbf7mr1845616a12.17.1797850236583; 
 Mon, 21 Dec 2026 02:50:36 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae.
 [86.98.194.229]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d02e5279d1sm866941a12.25.2026.12.21.02.50.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 02:50:36 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Subject: [PATCH 0/3] drm/display: hdmi: Keep TMDS rates without SCDC at or
 below 340MHz
Date: Mon, 21 Dec 2026 14:50:23 +0400
Message-Id: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMAyA4VcZORtYAgr6KsNDl6Y2Qqc0UwZj7
 75Oj9/h/1dwraYOt26Fql9ze00NdOpAcpgeihabgXu+EDNhjsXQJQqWsGANs2LiK6VwHoUpQQv
 fVZMtv+lw/9s/41NlPk6wbTtq70/7dgAAAA==
X-Change-ID: 20261221-hdmi-scdc-max-rate-f291fa5bc21f
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1911; i=alchark@flipper.net;
 h=from:subject:message-id; bh=wDTEyJ/TXQOSrFx7Rsi+h/XxhbQlBkaScVtbApKySv0=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRrstQum1eiPufMd9EjWu3Hfmbae6m9cnnln+BZ+jSz6
 /tyYV/1joksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKZ6CjvD/xyXpnuiEQwOJfoeUr7NaklH3jyd9DFfsFU7o+ugr+XGVwz/i+eL8uh
 FeLLY7+9smpRzdGHOz8COxc9KrCKW8V9d5LOSAwA=
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some sinks advertise a Max_TMDS_Character_Rate above 340MHz in their HDMI
Forum VSDB while leaving SCDC_Present clear. The HDMI state helper then
accepts rates above 340MHz for them, flags them as needing scrambling,
and only finds out at enable time that it may not set the sink up for it.
The source goes on to send an unscrambled signal that the sink can't
lock to, and the screen stays black.

One such sink is the Acer V277U, which claims 600MHz. Its preferred
2560x1440@75Hz mode fits in 296.8MHz at 8 bpc, but the helper picks
10 bpc at 371MHz instead. On an RK3576 with dw-hdmi-qp this gives:

  dwhdmiqp-rockchip 27da0000.hdmi: Failed to enable scrambling: -22

and a black screen.

Patch 1 stops rates above 340MHz from passing mode validation and the
atomic check when the sink doesn't advertise scrambling, the same way
nouveau already caps such sinks at 340MHz. Patches 2 and 3 add an EDID
modelled after the V277U and tests covering both paths. Both tests fail
without patch 1.

Sashiko flagged this gap on the patch that added scrambler_needed [1].

[1] https://lore.kernel.org/all/20260901193938.547E11F000E9@smtp.kernel.org/

---
Alexey Charkov (3):
      drm/display: hdmi-state-helper: Reject scrambled rates without sink SCDC
      drm/tests: edid: Add an EDID with 600MHz TMDS but no SCDC
      drm/tests: hdmi: Cover sinks advertising high TMDS rates without SCDC

 drivers/gpu/drm/display/drm_hdmi_state_helper.c    |   5 +
 drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c | 119 +++++++++++++++++++
 drivers/gpu/drm/tests/drm_kunit_edid.c             | 126 +++++++++++++++++++++
 drivers/gpu/drm/tests/drm_kunit_edid.h             |   1 +
 4 files changed, 251 insertions(+)
---
base-commit: 5fe591913550e288e3f19ef56d22f50481b397e8
change-id: 20261221-hdmi-scdc-max-rate-f291fa5bc21f

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

