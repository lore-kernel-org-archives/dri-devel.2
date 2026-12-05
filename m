Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF830606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=mieulab.com header.i=@mieulab.com header.a=rsa-sha256 header.s=key1 header.b=GrkMvcQj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1817010FBAD;
	Tue,  8 Dec 2026 15:43:18 +0000 (UTC)
Received: from mta0.migadu.com (out-190.mta0.migadu.com [91.218.175.190])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE84B10E8AA
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 14:52:06 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=lRss5jtpCR0qYaZDZMLVUWUxyUMM4iQxcazrB/+G+kI=; 
 c=simple/simple; d=mieulab.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796482324; v=1; x=1797087124;
 b=GrkMvcQjjELoCm2Oqv0FA6yPPnFaAC3b0OggiO9+NrtqeoHJHy6KN3iRudvrIxEyAy3ydF/C
 RPsCvfhLiBNyTZDhaoCCnbk4woAyh2MaSrabUzhm5X74sHgLaVdmThcMCow4LkZYd3Nz0J5sseh
 vDEa0B230xBB/6AI6XW+uk716hLuBv32pCUBVdRWmQPwx23LCy20SYbPKxK1EZhgQnvKUWIiq9j
 T2UHBsZS6jaOUdBi7QN7MsxwS/kBnX9NBJCuPjBxz0Z5aRTD3vo1OJwQA3oXBAPuswO73TDSD7K
 xZHsK4/lMfU8Fmj+8UhEXGCeDb1E2sizRLYed8QvDCRFw==
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id 3aacc78b248695bb;
 Sat, 05 Dec 2026 14:51:02 +0000
X-Mizu-Trace-ID: 3aacc78b248695bb
X-Migadu-Flow: FLOW_OUT
From: Zinan Zhou <zinan@mieulab.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Zinan Zhou <zinan@mieulab.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/meson: constrain the DW-HDMI regmap range
Date: Sat,  5 Dec 2026 23:50:51 +0900
Message-ID: <20261205145051.3998619-1-zinan@mieulab.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260718090710.70534-1-zinan@mieulab.com>
References: <20260718090710.70534-1-zinan@mieulab.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Neil,

Could you take a look at this DW-HDMI regmap range fix?
I checked that the July patch still applies cleanly to drm-misc-fixes
and drm-misc-next. It can be applied independently of the GXLX2 HDMI
support series.

Thanks,
Zinan
