Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C519B606A6A3
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpZKiHlI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2ED7411269F;
	Thu,  3 Dec 2026 00:03:54 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7161411269F
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 00:03:47 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bb61185057so86349325e9.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 16:03:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796256226; x=1796861026; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=i1jPqdV6C1LrSBRqlAwvwHeI5HvBHIAOm6qxplQeDLE=;
 b=UpZKiHlI7/c4VwWOdXpos0s0nDhjx1ogLqJThg7+MgXa5h4R5JUAK3cVvn9Q+7B6RS
 Qt0AaeyhA8vWlfH6SRYTR1EYdS9ThOPqoeJyUqxf9q3g5YU4DMWobti4Frz4brCnzTiI
 Id0xvM2nngT1qx3af4rgrNULAA1h0pLv/Kl+m6xSVce2c0ljAGSG/jh2wWR8zKktD3IL
 h1SRgm6L7N40nXfL7puCKYjtp34WSKYH3qeXuzM1VMrexWlwIpJzVigyxQRz2yUu5Oua
 j4EYGaVMmojgQh64iKr0FN6SHQYSqfi4u06Wy5EWTjwtp/mRueBtDj5pB4R5SflhFS7n
 8ybA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796256226; x=1796861026;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i1jPqdV6C1LrSBRqlAwvwHeI5HvBHIAOm6qxplQeDLE=;
 b=bfAIaWMxAdX2t9Lm3UW9W/Y9GiRgoGeC4mc9eeG70JLfvEAdF2BVQ3Evp2xxDwocBN
 bYDqLrPnvGswd2ED60PGYDCgWkFVqL3HFBPMobNA2oKP/YB886E5/aCNvOChrlMR1RIA
 B7mCliTjkkDrZIfYVf45g1p0DYJy2zoWZKQjyG09G445xc3elos0yd8v3rn5Hnp2kz/r
 S4XlZ9XurgqLTwhSHUOgWdadSlN3MvXt61QB6dzAYww6GRu8eKUPT9EegQLFmlk/dBjb
 /bcs4LRl9GGF1werpCBUU4IpGZR+opzIaoBtBF3gOINAJFFucIvDsZzK1DGenYiCbsoA
 N1kg==
X-Forwarded-Encrypted: i=1;
 AL+hErEx6mVEdrmU+j8u0DqGEzJJ9/8fcb9hNd7zZzWw0ijZfruKS//tpFgDoPF+Vwh4g/eCaIxdbIyghQQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+p3NpsAgvlucNEhtxCh8FmZt+F67rQWeKeIlAtLAjucegpwKXX
 O44mta08I4r8/yykQkTV1NMsIS2kDCfnBpy+3IcggY6HRLdvwhU8NRc=
X-Gm-Gg: AZFdTZdlNDxkmn2Rpke/ydLBIr8AxSIeTxn7ynLRG2QuXYWDXfaJGL6kh3AchXi8Hrc
 BVGHIwi4dOb0qZNMnbjGUou3BbO3g7BzCcKFRXj1myIrQBpfeDGa2Uwcw5h/8hY41BglSbSgjda
 rMR+owK7Ycw9E27cOm2+K8bHlitBhYBeo6QZ+s86QZsCGlyrEuCt+wD7KiYDQHW6w73e/wX1gZu
 t10OFntfMwG0raJgeiGWbTrgkZiCkz6d5w4kgQRg+4TYrt2b4xpSx93bI8+badM5ooN63osRftN
 wXO5VxamA5XjLHiuG744Ab16uPekvt73TNx0WqMRsRzIbg+KAzvS+aaB5VLyWW82iYpOXrCF05Y
 1vD3MiqGw3j9i6pe9bSPuD8bOBS1QDKGHFDP+jkJoLv+hoLyXzoFYf3VsMITHUTekS7yJ9In0ck
 4hx3yM46FDAjNP4fEgEj/tIRk6atPP/PXarC18XDptcADvWSBS5JubD/TdAxkvoX65/xA1ofnXh
 HiGHsnBWAN8DhJlBssmu8df9JbGqCgCSQ26jp+Ko3n9M7671Tu+6XjhAxijeD4MPYbd3IyS1kZg
 49ctEvkeenHj4P5zv7BViVeWulfeKKGWKsMC7UNXXk8tjCxbHkla6TjU0I1YztLAkbjK2wHDHRk
 Ll4pNyzYuAqi1Qw8=
X-Received: by 2002:a05:600c:4e02:b0:4bb:8636:dd7d with SMTP id
 5b1f17b1804b1-4bb88817f77mr805425845e9.24.1796256225805; 
 Wed, 02 Dec 2026 16:03:45 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe0055020sm49508025e9.4.2026.12.02.16.03.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:03:45 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Liu Ying <victor.liu@nxp.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 0/2] drm/bridge: dw-hdmi: use display_info and support
 non-HDMI downstream connectors
Date: Thu,  3 Dec 2026 01:03:38 +0100
Message-Id: <20261203000340.10415-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This short series updates dw-hdmi's HDMI vs. DVI and audio detection to
use connector->display_info and fixes HDMI output framing when dw-hdmi
is chained to an active protocol-converting downstream bridge.

Patch 1 resolves the FIXME in dw_hdmi_edid_read() by removing the
deprecated drm_edid_raw() / drm_detect_hdmi_monitor() /
drm_detect_monitor_audio() calls and latching
connector->display_info.is_hdmi and connector->display_info.has_audio in
dw_hdmi_bridge_atomic_enable() under hdmi->mutex. This fixes HDMI and
audio detection when EDID is read by a downstream display-connector,
when an EDID override/firmware EDID is active, or when an EDID read
fails after unplugging an HDMI sink, while preserving the cached flags
across transient RXSENSE power cycles in dw_hdmi_irq().

Patch 2 enables HDMI TMDS framing (while keeping RGB full-range) when
the pipeline terminates in a non-HDMI/DVI connector (e.g. LVDS, eDP, DP,
or DSI behind a protocol-converting HDMI receiver bridge such as
Rockchip RK628 or Lontium LT9721), where the terminal connector's
display_info never carries an HDMI VSDB. Patch 1 stands independently if
reviewers prefer a more general bridge-level mechanism for Patch 2.

Gianfranco Mariotti (2):
  drm/bridge: dw-hdmi: use connector->display_info for HDMI and audio
    detection
  drm/bridge: dw-hdmi: enable HDMI mode for non-HDMI/DVI downstream
    connectors

 drivers/gpu/drm/bridge/synopsys/dw-hdmi.c | 45 +++++++++++++++--------
 1 file changed, 30 insertions(+), 15 deletions(-)

-- 
2.25.1

