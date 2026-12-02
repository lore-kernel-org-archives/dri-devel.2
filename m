Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB85606A334
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 07:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=B59kDksZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A60710FC8E;
	Wed,  2 Dec 2026 07:18:53 +0000 (UTC)
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com
 [209.85.210.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0008B10FC8E
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 07:18:46 +0000 (UTC)
Received: by mail-pf1-f179.google.com with SMTP id
 d2e1a72fcca58-8a070781f63so6068642b3a.1
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 23:18:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707;
 t=1796195926; x=1796800726; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GpFyGsNUKiDgvRcafHgNURQDrz7Z9FX+zKC2iNz1V4k=;
 b=B59kDksZOYLDWEkPjd5sCt6HM3P7hKwN9lxMT2NEhvlRqG+7ySv7A0BdsOOYou3sbA
 1pnNtwf6DSoBs2SptiyIjDEhVIwg546SETvgLqRSAQ8V/K49M/C/lzTfxAcn1iKrBCAM
 fHxtaxpisuLTdL5MqkLOqBrYTsaP8ovLoLhI0yAaZDMznuxuVviOp5PiSOatVHZtOEmF
 D697lTsejCbmDdwZAmVgXRmNpuubW2tJaL2sFTZzKtXliJIvzPAdD+sIQ4megwwhpvnr
 Ds8X4pMOU+k1fah7BqUyI9hnbQSOjVivRYqwY20ip0dlUUwXBPB4DRxociQtv2IYdhw/
 TkQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796195926; x=1796800726;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GpFyGsNUKiDgvRcafHgNURQDrz7Z9FX+zKC2iNz1V4k=;
 b=PbkTKb6pc7n8bqMUX5skk3eez571FTlhmxc+7/bq1Wqee3pAuv9gcUx3xlU8oVpGpC
 R9sa9e9lYVoNQ6scnvdGA9kkkKZ2G/JZOv/YzRuWyxUlZPCxr4880n5MQ64gbtF7JVDj
 Co5N1AhF19/1FThYemTvu1vH6akwF0ib87vaNd03heFGwv+5ueJtQj1nGrd7rF1Wqz/S
 BhPH180MTdgUJTBFcB1bEx59uNNiJ0LAXkW3pownMqWAwExwwbTh4K4m/Y53M1nDMG+A
 0T+PKV6xrHrdLNIXGcH2deF8eMijoXofyUyE5+YRHLHHaB/9t/TPyoIZLwqC5Opz8LsA
 mVTA==
X-Gm-Message-State: APuU4Z/wxb96EjUIvLswn7fCNmWH/wIu+lh4enUA5D/vBgAF9KnSiqdj
 mP6VSQo9SH663G52//Ve4MgiZeMD0yZ7+f23WZJDOFlgwkxvEvIKm46b4y+slawO1Vg=
X-Gm-Gg: AZFdTZeP6BCX+3s6m6VTcYicyoNZVDI5n/oEXTmhENqSTISl7dNeCe2NTgD1XXz3kSl
 fey6Not+Kb3775XJYAVii1HY0L9KBKkZSgmhcGZyqqMZkT01TPhTmZd+IiluE5auL7O0XsKvOBX
 oxkJRkRiohBI0Hc9SK29OhB7IlPETm9RydnWz7jEFZOmXHL+rOjjoYQuYb9B9fIi9JBjjr0WXzd
 jbK8Aa/fraCzk1XP18+3nPayWgy7IejyEZVP73+/hQX1uh8zEKD6Ly+BqMmne4wpZeyJNsM2StW
 QrMItr9xUYE0dORE3ySvhCHwKjOtogXfdmLoJXuUr/XK9Fgc9tQlNxkuPn/8y3synNMkDh9zshs
 mDTijMwPJThm218CZxJoY5uvwg25jw8hF4nw1AlTMQbx4wYEje63oqaFJS1s/g1z608fA25oQDZ
 swc86Vbq9qXjcbtXjI3UguwFPbtOrhfdNFTU2CZR5we4dW2nYVk0tEimRMMZkl/+G1HahybW6TI
 F6IXrSdsIqHqYAVdCxSDkP1kWshFjivT6xmJ5Ld6pbR3SC4cv8YAjDiid/gNeFIRropuqrsyUk2
 EHv3eQYZ7cSLIaIAdmlCiXA+MTq3/Cz7RqT7Nf/npteqNdosyVnxE2G/Ou4Trzrm3cLmrvkCGIa
 DUgIr
X-Received: by 2002:a05:6a00:90a8:b0:882:2195:5a6f with SMTP id
 d2e1a72fcca58-8c87ce3485cmr38992932b3a.43.1796195926506; 
 Tue, 01 Dec 2026 23:18:46 -0800 (PST)
Received: from zhk-cbg100025892.huaqin.com ([103.117.77.128])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c873c1cf5bsm21300663b3a.52.2026.12.01.23.18.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 23:18:46 -0800 (PST)
From: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
To: dianders@chromium.org,
	neil.armstrong@linaro.org,
	sam@ravnborg.org
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 daniel@ffwll.ch, airlied@gmail.com,
 Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
Subject: [PATCH v1 0/3] drm/panel-edp: Add edp panels used by mt8189
 Chromebooks
Date: Wed,  2 Dec 2026 15:18:11 +0800
Message-Id: <20261202071814.2318525-1-zhouhaikun5@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a few generic edp panels used by mt8189 chromebooks, For
BOE-NV122WU0-M40 the enable timing required 50ms and disable timing
required 100ms. For CMN-N122JCA-ENLC1 the enable timing required 80ms
and pre_unprepare timing 100ms. For CSW-MNC207QS3-2 the enable timing
required 50ms. For HKC-MB122DS01-1 the enable timing required 80ms.
For TMA-TM122VDXP01 the enable timing required 80ms and pre_unprepare
timing 100ms.

Haikun Zhou (3):
  drm/panel-edp: Support NV122WU0-M40 edp panel
  drm/panel-edp: Support N122JCA-ENLC1 and MNC207QS3-2 edp panel
  drm/panel-edp: Support MB122DS01-1 and TM122VDXP01 edp panel

 drivers/gpu/drm/panel/panel-edp.c | 5 +++++
 1 file changed, 5 insertions(+)

-- 
2.34.1

