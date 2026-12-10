Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB604606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iDYoFfne
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1803710E182;
	Thu, 10 Dec 2026 00:28:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D35F10E182
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 00:28:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DF6DF41354;
 Thu, 10 Dec 2026 00:28:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796862511;
 b=CTwjb2VlIZWhG6/R9TDG0z6YIOYqgavdNk8mDj2I3cq18o0O0YTH377IhOWX6DI9HkcS
 vg81hPYUbYiPOhVg1dbJQsqqPJDnlOWLXEUw0Wme2N1mWZ6DFN2Ls6bZJSJNqo8REAn6j
 b0OmxMSmfcr+NEl8wiYP0zt8dkjpmtGW/Q/rZKZ3Hvzz4pYVK2HM1G88qPA0w5uAXultX
 PI2SZihU47ZCXhrK96cq7bsrVqloMlBrQjKk+i+tVZkCyOtI+KMxclwB43oIDqwVyZg7I
 SLFUdXD3NdJ8XGN7ObFd/n8QP3Oa+TjbnV0rwUsSpbLnY2spAVqVhWMbvw4SKQle8aA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796862511;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=rkaUpYipdjmAAGp+bxnAuC4m6J4SE3Wk93zr7SyykOM=;
 b=L7D+cY1S+1rs3Z676tOQ0XuH8GMTyrGzBdOOi2Prl6WtAqc0jKiuL7na7TzLTgyly7/W
 RzceNvuXNrZA7jAoGYBflj+NwyLN2Ez0COo680ENf8M+bOSUwRHYIhRbmaUQDO5tvKG56
 slazxOEsnsl3oOZEP1o66L0gbWlG15cY/QeI6d5uaUKH/d3qaXqf/tZ7u34AG1nSVgqGR
 U8xZM5cYgSJ7toAVVIPh4o3q4LtdjgnPsrCabsUW1i8qh/GaV8AB4aRyyyy5hqu/keAcZ
 1cfxD/tX2I7/MfUSp5F5mPdd0sKwWFDGYMPwc88KrJFXIqW3lCIg+afQNZChw3k7tfA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 3C22F1F0092B;
 Thu, 10 Dec 2026 00:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796862511;
 bh=rkaUpYipdjmAAGp+bxnAuC4m6J4SE3Wk93zr7SyykOM=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=iDYoFfneNrpze4zrgqzDnbm6WQIl75lD5Qnjv91tew2j2WjBb2kqjYhbknQkY4EJM
 YsRsFYSg1yU8RrPtEdw8B8bI9U2lF18ZotsMM9eabO7NgAU6+yoIJi99FFDK8e836t
 ov/lm0jvIJCfaHSDHBFhmsjAnNo9FgooBs9fc2xOLK/s7d7wS9fUeyKH6wZWaBmR/l
 34hbnJRfsuHFBHiThPLQ9rCpYrOlHeqB9NpRUWfjGRgEnxzceU9rc+yblcSo3qUs+b
 Zm1B5pLYafLMwmcLKIW3qH5SV1z0wjBa6i4AhDOltSCguSSqZgTcIYoOJgA6MvfwG6
 tQlkZqY8jxaDA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 9260751C78;
 Thu, 10 Dec 2026 00:28:30 +0000 (UTC)
From: Aaron Kling via B4 Relay <devnull+webgeek1234.gmail.com@kernel.org>
Subject: [PATCH 0/2] drm/panel: chipwealth-ch13726a: Drop 120hz mode
Date: Wed, 09 Dec 2026 18:28:26 -0600
Message-Id: <20261209-ch13726a-drop-120-v1-0-955aa0fdfef5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MywqAIBAAfyX23IJu2etXokPplnuxUIgg/Pek4
 wzMvJA4CieYqhci35LkDAV0XYH1azgYxRUGUtRpUiNar5ueuhVdPC8sCnejGzW0myVnoHRX5F2
 e/zkvOX/I7lCFYwAAAA==
X-Change-ID: 20261209-ch13726a-drop-120-f513084bc2d5
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, Aaron Kling <webgeek1234@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796862510; l=929;
 i=webgeek1234@gmail.com; s=20250217; h=from:subject:message-id;
 bh=kxkIMoF+9TV7+WNAkWsP8FR8oUN4MPWCo1Vld0SAmqs=;
 b=KXInEyTpgezIFFOkS36rBkJES9jCnIYofvxeoo6zD78FY37GO4tS7fYBF2PJy1KNb/ZyqpgxU
 wNeavpDcamGAxHTz9NC/d0WDPxzay7RngnLV7kHIH+NByuWY06XHIHT
X-Developer-Key: i=webgeek1234@gmail.com; a=ed25519;
 pk=TQwd6q26txw7bkK7B8qtI/kcAohZc7bHHGSD7domdrU=
X-Endpoint-Received: by B4 Relay for webgeek1234@gmail.com/20250217 with
 auth_id=342
X-Original-From: Aaron Kling <webgeek1234@gmail.com>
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
Reply-To: webgeek1234@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The initial submission of the driver included a 120 hz mode as the mode
worked enough to push pixels at 120 frames per second. However, the
colors were off. The expectation was that color correction would be
needed in userspace to offset this. However over time, no solution has
been found to make this work. Hence, drop the mode. At the same time,
switch to the preferred cmd mode as video mode was only used to support
120 hz.

Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
---
Aaron Kling (2):
      drm/panel: chipwealth-ch13726a: Drop 120hz mode
      drm/panel: chipwealth-ch13726a: Switch to command mode

 drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261209-ch13726a-drop-120-f513084bc2d5

Best regards,
-- 
Aaron Kling <webgeek1234@gmail.com>


