Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B4AB606A686
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:45:23 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AECFF10FA66;
	Mon, 14 Dec 2026 20:45:22 +0000 (UTC)
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com
 [209.85.222.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 527CF10FA66
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:45:22 +0000 (UTC)
Received: by mail-qk1-f177.google.com with SMTP id
 af79cd13be357-93f2f2edb19so6089585a.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 12:45:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797281121; x=1797885921;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FNICQi6cVQ8IncwkYKDgKX3toPpId6+2lTcoDqgAMwA=;
 b=J2KVtVEtjOH6mY6O61tPou3peGfconvOwIzsdw3hloQ6S7LvpAT9sJvgW2jomIX3pg
 vVBgoQV+i1qXDeS2q5pouQrjhps8mwEAt6Q6P9pszJCfWuZIDL8dhyxWwFqTh7h024Fw
 MxicJFPR2lP6SNr+CrK+kxQf0v7Mvb93LBM2WMZOu+7hF5KWPClDOq8TVjOOXrna9QN4
 yyBoJMeClO4p+AcFo5waTQ/IWdwjm0MFI0AmXULpg+cBz/gWyoBDIyokKgYkIfz7rfSt
 fjBOZtcSYqnNuxh508GJQCAkC6oy7tjUIo+sfavGZfWLDGhzkRjb+2+4izwBde3rB9hd
 fplg==
X-Forwarded-Encrypted: i=1;
 AL+hErHmuKD4pvoVCskZhYzlvK/0sm9/H0A6QeqAB51Xt1emMDUs4ox+Dbxd6cvlFjOOQOThFa7zPCQtioQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z89Sw0wgBl8XArxi0hITuAyeJUWGoG5dpSCIA++wwrF/DAfUn8l
 YItO1vGfzxPhrAfkp1LIXGIeTlDMVXeYmhlTJGP1LH+ss5xZLmrDNF8yYncStXJv
X-Gm-Gg: AZFdTZekat4el79Vci/Mk/zlYWdctM4/cAjYIOewXsQ9kQY7a4HDRMisJAw3oiR1amV
 odq6tskGR5MX7Gm/egZIHxWCHxFN09ApCV/6HyERVZxRsptF0qX1cdMI0YHA8GTrVMIiPTpvz26
 Qgn3TtmzbVOth3gLCjhNeBLDgjieZhvoG+J490MA+SmvvSHdxu0qKzPdowFqbXtOVK/o5cDoGBO
 dQvabWcvoeBB9I82B6YCZ5Kh/YpHpcz+5ow4DmioeHumyZ/Wg8bCDWYnMTVNCGKb1feWhOXWv2E
 JOaU7bsvdjesqLVPb8ILTwGTmTC0uNbNt+/pvGadetK7ep6gPcTHu2Ac7MtRWnfwT3ghpznX3hy
 IKfMRhODPeGl3pTtrJtWHOHzHj2AeyY/oi+WVwjQO1t2FN1ANfwJS4qZ4QWaQhv5sK8AQY64tkY
 GlCmHxKd2gVCRtprUT2/MM1E9qPJ+bAX0nQhv/9YQOohOClOKL11KkOA/xSoAAWdjQRdKytb0Hg
 YHsZEspuElZHUDlgCd3H1ml18uxDsAn9EsFRSaqfcIH3Z/VT1hV3bCfzUbBOK/K6FInINZgPgDx
 sC2hgQbPURe6+Yarlx268l4VA2J8AaY3kQl4lj8aL9ftZTQPDFVmXR7jH01G9699
X-Received: by 2002:a05:620a:d85:b0:93c:6e1d:96af with SMTP id
 af79cd13be357-94afdef6576mr1580496085a.49.1797281121006; 
 Mon, 14 Dec 2026 12:45:21 -0800 (PST)
Received: from 0f775ce96558 ([2601:183:4602:fe4d:519c:99cf:e2cd:daf3])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94cad7544c6sm11241585a.28.2026.12.14.12.45.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 12:45:20 -0800 (PST)
From: Dominique Belhachemi <domibel@debian.org>
To: Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Michal Wilczynski <m.wilczynski@samsung.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/bridge: inno-hdmi: reset DDC segment pointer per
 I2C transfer
Date: Mon, 14 Dec 2026 20:44:51 +0000
Message-ID: <20261214204451.16261-1-domibel@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214202652.12746-1-domibel@debian.org>
References: <20261214202652.12746-1-domibel@debian.org>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes: 412d4ae6b7a5 ("drm/rockchip: hdmi: add Innosilicon HDMI support")
