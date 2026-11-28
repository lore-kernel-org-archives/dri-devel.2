Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3044606A325
	for <dri-devel@archiver.kernel.org>; Sat, 28 Nov 2026 16:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uo7Telr2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B10810E7A9;
	Sat, 28 Nov 2026 16:29:23 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 656B110E7A9
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 16:29:17 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso69523135e9.0
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 08:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795883356; x=1796488156; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oaqMAPDqo4CVsQghvM56aonjTa5VMPXE/zJHzseSvyQ=;
 b=uo7Telr27ZAxQh/Sa9dWbA6KlOjuKQ1khY10f6hBipxzxzmppKC6qxEXgpa6DL0eVc
 jpG/IDqhDo5sSP9I309+u1br1oGPW7vqV23fE+9DAe99cMQIPab7iZybTKWnWta/ROal
 56ZhC/u/cIKzusBP+GxNg30PuiCuSjpOtTHhnwo6Yqlp3ry1uWX7eDG0DPoOR/MecOBM
 IKBXfCKDUinLII/cAQhI25tdTCZDru4vliaNnp8yD6qBD6aJ8G3I3AfCn2BoA3UvmqXw
 OuXcAXCgNfWzMRBb+s5WKz4LZzCt/xtyDB27EwW5qQTOXoPw01YWvNvTNTI0rrxt+6IG
 2BkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795883356; x=1796488156;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=oaqMAPDqo4CVsQghvM56aonjTa5VMPXE/zJHzseSvyQ=;
 b=c4gXJA3G+B4B3KgC9ttmwSrcKhlkytt1+usd2sV0X6/WWJiaBinFMgKfxcQb83/g0w
 POBSawZMJU5Nfo9JqVMWGHR9qOBANLLlwnPmAoeEeDJRUkdvlzAoYbwD48zGdOiDjooX
 8d5wM6gmT9SjtrAhWJQ4pehtOrHcHxTZBMOXTkZ9zQah7Y+JYzcpzsCBVBkAij8ZmE5B
 Fsn1ua4YAg3oEJRwoWro8WmmQKVA5yKLh2+tYVljIY0M2xA1PEJ454nJqtdb1isamSQT
 CvvZ66mWEstn1D61edf3PkcU5taCAeUucSy25Cy8GmKYVvkX9h1mMvjvAuih45iJZBpr
 l99w==
X-Forwarded-Encrypted: i=1;
 AL+hErEDe5RbXJdwTLD+1X4mdPPu9fWHq/5TMwzkKm06vVOjhI+Q4ePFyjI19tch1Mm/7ZI5vlORkQjK4uo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8hhgcOzAlzTMAhgEElK4AB0QSXihKJUtrGCKED3f5nG02X02A1
 9HGmKY6weZiKjgxS6SXR6oupanK9d1PCSwJqyNGIiLq67stKHuLvnRMQ
X-Gm-Gg: AZFdTZf/rvdbC/Q+GNs2vqYX1+4EBEawP0ofRCDI7NEHRmTt4I+j5lh8OkVPPx6qHtI
 xWX1a8WCWbEg78B3pehxGb4+I4GLykQDT1pHoT/vS36WxplUgOFUN4ZCQ1xLHGAlYf+ryYtzry8
 WethpctCKFjHmN3cJ/4j+XM/dwAcyIr4jdqmoS618QgDvZ1cW2Dr66yiOizEnncrDdTlg7rK6I6
 72dCq8YFjz2FR5MQzWQCquDiV0w9fxwn+EtGIb1CTzTXZlgmgxNCvcqJXrRvvsloYsx1Jkhuush
 Gcef2pliT+gSgol8fLfNPa/ZOV6yOvlB9zlbLIF3hFxWZT04SI0xUQzW43cw7ggZw9nu0gwaYYl
 PKWJttxKk3dxYbVqE6rl7ZynVDaVUT3DlXWMM8XGosSHJG4ByS9sjz90d9GTUBNH6f6RozP3zQ6
 /FQOyM4FtUGNJv2NiAEwradP71Bofh80m7QDdLhnUPX+5VKkrtNhmhLYBCLCZRmn+c77KLv9IXG
 oNO+jQkYz9nvzIeGbEovmu9Gg1UgBBkh8pZp+6tUSsqV6DcdZxdTJ7ElDSXUN//TePQun01ldQg
 1k5I513SWO1Ejpfe3mftKpujqijyBgiuwF7rCqrwO/r4qdv2jmE9M44/HnLwxqchjdqUBmsCnff
 UnxGASszeZEiRQ8moQAgzzdNbBTiiSOWc7AMS17IVjD1KEIduVcayPpNFz5q+gIdhdqHV
X-Received: by 2002:a05:600c:4584:b0:4bb:6c71:b269 with SMTP id
 5b1f17b1804b1-4bb8881fbd2mr569003715e9.28.1795883355573; 
 Sat, 28 Nov 2026 08:29:15 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net
 ([2001:861:39c2:e340:7966:a38c:a84a:d91c])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb895f7bc1sm307819185e9.3.2026.11.28.08.29.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 08:29:15 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Sandy Huang <hjc@rock-chips.com>,
 =?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
 Andy Yan <andy.yan@rock-chips.com>, Liu Ying <victor.liu@nxp.com>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/bridge: dw-mipi-dsi: let the glue compute the
 hcomponent lbcc
Date: Sat, 28 Nov 2026 17:29:13 +0100
Message-ID: <20261128162913.2534854-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <125b59ea3e5c6d48d325b3ea0c04dbba140bf1c2.camel@iscas.ac.cn>
References: <20261101143031.880389-1-romain.tisserand@gmail.com>
 <20261127095556.1794628-1-romain.tisserand@gmail.com>
 <125b59ea3e5c6d48d325b3ea0c04dbba140bf1c2.camel@iscas.ac.cn>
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Icenowy,

> I have to copy the ugly extra lane bandwidth logic from the rockchip
> glue to make my panel work.

Then the callback should help you too: with it, the TH1520 glue can
return its own lbcc from its lane rate instead of the core guessing it
from the pixel clock. If you try it on the Lichee Console 4A, a
Tested-by or a comment on whether the hook fits your glue would be very
welcome.

On the GPD XD panel burst mode is not an option: the ILI9881C on it
gives a black screen in burst mode, it has to run non-burst with sync
pulses, which is where the lbcc mismatch shows up.

> BTW is it worth to get a GPD XD for $50-?

For mainline hacking, I'd say yes: RK3288, 2 GB, 5" 1280x720 ILI9881C
DSI panel, RT5631 codec, ESP8089 Wi-Fi. Display, sound, pad, Wi-Fi,
touch, accelerometer, LEDs and suspend work on a mainline-based kernel
(6.18 + a few patches); headphones and HDMI are still open. Boot is
from SD with the vendor RK loader.

Thanks,
Romain
