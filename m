Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF23606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 15:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=axmNMRHl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7549010E364;
	Sat, 19 Dec 2026 15:38:31 +0000 (UTC)
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com
 [209.85.216.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 63F1210E364
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 15:38:25 +0000 (UTC)
Received: by mail-pj1-f53.google.com with SMTP id
 98e67ed59e1d1-3b542b4d7bcso1307423a91.0
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 07:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tle.id.au; s=google; t=1797694705; x=1798299505; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=yDBndH3TMMysYy8qI75iSGTR9oENkoftLiTw1b0gsLg=;
 b=axmNMRHlGpT8mN9/CkGJBp16NLsv9aBCplA0zLj2XBLYsW2MmzMcH6lSxPRBCx7XM3
 YSCXz2ewRnVQUChLW+I1GVXLwGzSZ2m3T+S3UohoqxU9OCUlJfI3MkwQzNb+LC/gpfKD
 77xTKns0Ss9Qutlc+Wv6DzrJ9bZnJbb/GInSdGvJ6qKwaUO+b0JNhDdE+YFRAyazLC43
 zdOil6cmFkZVujkbAov+eYBhkZsyiRnoF9+KmWJKB/5MqysVjC5vEGAlY5lrinsDiyDu
 oWX5lXsuZLkeVPSAAzKjlUX4KvlvDpRrTER5d+h/UXiGahIVpQxbukLHJY15W0QVu2Om
 rKrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797694705; x=1798299505;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yDBndH3TMMysYy8qI75iSGTR9oENkoftLiTw1b0gsLg=;
 b=bZ4847RTghw8YoH6PaqLxhBXaGJ0f2iBPIKO/6jUW1eP5QQAdyeEx5oU4dj1oKXvqL
 aqgoLDxPkurg2RQ7s2dCToKLUJl66wcAPjhyJsRIkmZM8q1LsMYkBJAJlr3b0R2BK3V8
 cWydGi7C9HbPG8Sexh//VK/DXdOWN/eTREeu8DmJ14I/LpO/YdH9Cm9CgQIxNw0RLhk6
 9z6+/VB3TdD8qAfbSD51S4V8c/MfhpK9oRkcpyR2LMFgx/PrliSjhKguhMu0YKgZ3GW+
 nUar+KZmmFf+2qz7hs5UOjuPdzUXQN7/encj7EmufWOJoUZ1d9qrZxbfhut1mEWLFosF
 TtCQ==
X-Gm-Message-State: AB4q+uFSVATLKQqkkiCNhJ+u5jusBYN6iAIligPW1zd4LjSyp85CtdzX
 +bqO3X1RVvKs9A1YO89RNZMgWOl00RBnIIzFN2MuWiedy1wXusONAyoKWfBlwvoPe8g=
X-Gm-Gg: AZFdTZeByOH2tzFVpUt0WQm7nd3LoLGdxkvh1YTfZ6T1dS8xmNs/huq/qfB5jYvZ12O
 TchoLON18DOuqzp41Uf8413J1pm+7bUJ5xjLo7r2IONLoIywJ+XSZiY9AR55869iVfJNmwNy9Xc
 JymrOnXdaijtXxIkiU4uS44TGaOZUoxZq9RCLUPGeQn4HHRB8XP2I2PKd+cZRgPD3jG2A5yg7jV
 iRSVUVGQ2P84XijjyH3vGke7Hmd6NV5aJrnl2SPBeEXlk4kx2L4lWl50P5VNp6O58SWPnu36g1l
 ZpxvetUxx6Rc4Q4MQlvBRSv/Q/pQOtwyRInip9v7sC3hFfSbpoOM6jIFcmNwRUV/w2UnC5g2CNU
 bMcvv6JtIuETKRpx2mfrahYe8z26Pv5mlH8JmTMrvAW1IOTG0JTPC943k/BUksiK+GdlFxtXWRt
 rfqMPVyu6Y4wQR5i7ko1pF2r6ucNIKe6l3Om24O8kKbgRMqrk9lsjKfMFS1Nu8AQtqG83IIbVHd
 27r/26b0IlSmpm5bP7oA+/c0FiE56OH/fgsm5mpeKYXPZ9n6e19DYAmbpN8ivejcJZLpsApI5Ry
 2eRqyQKS5pdJgPwSUcu0TBjSxDr5euO1LFRrdiAFLECueM05cs3AzFjkaADJ5J/4IdSX1N+lvbk
 OhVuogq5472UxIQ1cDAC5jwcsFy8EPEzcyQvvlhSuSAjcJxH6GRZhDBAMrIoyt22TxEzTMJF8La
 rVE+Ogp3SnotOCETaAHaRxdvHQP2Sq2c53SvhG
X-Received: by 2002:a17:90b:2885:b0:3b3:a421:7e00 with SMTP id
 98e67ed59e1d1-3b9b41851f6mr1654903a91.16.1797694704548; 
 Sat, 19 Dec 2026 07:38:24 -0800 (PST)
Received: from MacBookPro.lan
 (2403-4800-34cf-9200-6d56-c0c9-4f18-45ac.sta.dodo.net.au.
 [2403:4800:34cf:9200:6d56:c0c9:4f18:45ac])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f246097ed7sm1512881b3a.7.2026.12.19.07.38.20
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 19 Dec 2026 07:38:24 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Dave Airlie <airlied@redhat.com>, Thomas Zimmermann <tzimmermann@suse.de>,
 Jocelyn Falempe <jfalempe@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 0/2] drm/ast: EDID and hotplug for the IT66121 on the Raptor
 Blackbird
Date: Sun, 20 Dec 2026 02:38:13 +1100
Message-ID: <20261219153815.78015-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Raptor Blackbird has an HDMI connector that is driven by the
AST2500 through an ITE IT66121 transmitter. The monitor's DDC lines end
at the transmitter, so ast never sees an EDID and the output is stuck at
1024x768. Patch 2 reads the EDID and the hotplug state through the
transmitter, which sits on the DDC bus at 0x4c.

Patch 1 is a fix I ran into on the way. With an EDID, the monitor's
1920x1080 mode at 120 Hz ended up first in the mode list and was
displayed at 60 Hz, because the CRTC picks a slower mode-table entry for
refresh rates it does not have. Patch 2 relies on it to keep the 120 Hz
mode out of the list.

Patch 1 affects all outputs. Besides 1920x1080 at 100 and 120 Hz, it
drops 640x480 at 67 Hz, the DMT modes at 75 and 85 Hz for 1280x800,
1440x900 and 1680x1050, and the ones from 65 to 85 Hz for 1600x1200.
All of these were displayed at 60 Hz so far. The mode list without a
monitor does not change, as it only has modes up to 61 Hz.

A few things I'm not sure about and would like opinions on:

 - The probe for the transmitter runs on every device with a VGA
   output. It is a single read from address 0x4c and the result has to
   match the chip's four ID bytes. I did not find anything that
   identifies the board from the driver's side.

 - The connector is still a VGA connector with a DAC encoder, although
   it carries a digital signal. I kept it so that existing setups with
   video=VGA-1:... keep working. I can change it to HDMI-A or DVI-D and
   move the code into its own file with a transmitter type, like
   sil164 and dp501, if that is preferred.

 - The driver still prints "Using analog VGA" before it finds the
   transmitter.

 - I don't know what configures the transmitter before Linux starts.
   Neither the BMC's nor the host's device tree mentions it. The patch
   does not depend on it, but it leaves the configuration untouched.

Tested on a Blackbird with a 4K monitor: all modes, cable unplug and
replug, cold boot, reboot and boot without a monitor. The retry and
recovery paths were tested by making transfers fail on purpose.

Trung Lê (2):
  drm/ast: Do not use a slower mode-table entry than the display mode
  drm/ast: Read EDID and hotplug state from IT66121 HDMI transmitter

 drivers/gpu/drm/ast/ast_drv.h   |   3 +
 drivers/gpu/drm/ast/ast_vbios.c |  11 ++
 drivers/gpu/drm/ast/ast_vga.c   | 251 +++++++++++++++++++++++++++++++-
 3 files changed, 263 insertions(+), 2 deletions(-)


base-commit: 078561e859fc2ad49dd792a5e8a96606664dd236
-- 
2.56.1

