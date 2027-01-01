Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8391C606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 00:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxv5ZIdV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E3CB810E90C;
	Fri,  1 Jan 2027 00:16:51 +0000 (UTC)
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com
 [209.85.218.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 06F5D10E90C
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 00:16:45 +0000 (UTC)
Received: by mail-ej1-f45.google.com with SMTP id
 a640c23a62f3a-c59da68672dso58059466b.3
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 16:16:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798762604; cv=none;
 d=google.com; s=arc-20260327;
 b=BBPiJk3TeWEGMVbKGpC4RD0GTSWdlBjqqv9HR2ROsndncUt28ZxUfMi+hn5MB0n9UW
 21KAzBTkO3eZbl+2RXf0lIDEYyopZ2WQP6ezj2Q4DHWCdnvReT84yIvFrp5lANgzgphC
 ZN+dzFsziOkBYtsRr6v1GB6feBx0lBsaYhdN11rM5mBM3omXcYNBDsoq928HkLNHzTKO
 dXwiupZug7MC98SqYKrJIt3kc3q88+IVSmLl5PKtqKpDio3AqcM0iv4z74ymhiJm0HhM
 qmJYHRBWMutZsuRTXuH3aleAMabvdSvy2TL0+pwuBXcEe+GO5R/CzSpST74cjkswQbDj
 qK+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=aI+Q8wAlLmTzeMduevgU5DBHh0MEiyc4N/+0OtZhJnY=;
 fh=bN3WHTlzXcVIr2RkgMpk3NXK/DwXOefqRaFpMbeYf7s=;
 b=GVrpM7A5nosEObeRsARAGi3ejBP6cMeMge6BSIif0KXcEeAcrxpsMwZHMuQbgqqs/R
 DO7XbKJ5F6jjnxslonT1K5+fk6BsZsw6k4CAp4gCyAh5iFoDlh3spH+7cC3qkhpC/eOa
 Gfja4u1TvhGBEvAD0IPrbXh/KDJ2GGuzJUWh0WBQO8n0b6Ug3XrAsEyAlYWkO+Bz3FZP
 u6cYZrmv5SbG2nufBqgculNAYNDIrbnfoVJ4ANF1meZwj1fN20zS6A1qTv5y8tGnAF93
 kMS89qROnyHuAWCHJfXLqCqtQiP1HZNDD4UQI5BTmfOjaBjH2ul1bnHW7tjvQ0v26TTb
 lXpA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798762604; x=1799367404; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=aI+Q8wAlLmTzeMduevgU5DBHh0MEiyc4N/+0OtZhJnY=;
 b=oxv5ZIdV7H5IN3yGPSkWoR+9sdmEOLsmKSbRfUZFE3bZdYkIXL3eraUyzbxKmC3yE+
 UoajFgojheI+kzvmjXMmUisPSbvPbITWkeUVJDVmDoUI+JcD7wtcybAg3hWmAZ7Prpkx
 EnzKOr8ZI3Tyrfg24keB6rSWhocJVR4MtzQay2/KHZBGYrqP2Cp/0qajx85wzxLDixE9
 isehu1LUClk9gpX++TkTbuOMUoxn/4uaiFI28zbMUzctxeWt6JRfJnWB2uq9AT6I/blC
 LiyFsEuhnrVSIoqvbIWWn+Y8PwOtqOqQo4VoJrIeaALPCk8eng85lKou+LhRouEqKeK7
 cvuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798762604; x=1799367404;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=aI+Q8wAlLmTzeMduevgU5DBHh0MEiyc4N/+0OtZhJnY=;
 b=pdR+g+tGe8LK3hGuxPIIg2htmLRHzS2hB7KcMhEtykno1+iMzJ40o7naCLYMiY2Q3N
 2xFzGS/hxMl22jl8PgtCGvo/Opy5LejtwHoNx7XcU2Wc5dYIco9HiZ7lmP1X+e3iTqSj
 ZjcPi2U0oNdvBUTC9X/lge9YnKcLD0iScyIRT7Jeh0YLkV0qBdHiyX5z28NsVx/aIc9J
 FssxGekOhCmnZFpThJoMcDpp7XP8oIFsRNqw1yhnn58rLswXVDy4vBN6i/RIhH/6bOdD
 i8WFXEIjrphMV2RtDzg1yXtzcfJfZkQM4XJ1DJu+2/U6z4M5QHyNfdrFETfvI/y7JHxA
 GBrA==
X-Gm-Message-State: AB4q+uE9Gh6oWUxDcNy6EnzAOILtEjS28eEF9HL1gYlei3DLVoCAY59h
 0o6VWyoc56Xs7Rj16iSVp4AxPni36/E8UJqRcKBv+Rt7g+17zp032AHXVcZ293n7JvFaGhT2vBj
 mIXCBdozdg75x9yFvVhGfoMWidxUom8j+VEmt
X-Gm-Gg: AZFdTZfkzQ+xiNKiovSCgOh7bgDxu0qWj76WEOSEwUQOB6g+bYiYLCUr1KAT9JFstns
 w44WEB6CjEuZGyx/p4HCvVQs4rA6jaTkljteSicFhavK8X3pC9x8dqkUkpedXkos0unkHqH8fbX
 /OU6h3bZ635sINGNOX3PFs+FfP06ebrLd2bxWCJj3iF9ftKyhc8prIyvf9h6/So0//S/NPMiwHV
 kIfY8iLlYEVAOsUpdpr6g9n0HdzzbUhkNyAzMiI4n8ndSL8kGQJrX+TkoDeJpCxCpEghn+0/fe4
 ASbxLvP52GUigd4XhBIZIV/vY0u2YXjJLxYKWe5G/exyUSLwUh6ATnZOt/9pz4fH7U6FNcf1jiY
 el8ZcF+nvSY3HfpSvn+SqWWW4aKdu9xdF7OFH/+4T4Jn9cxtIxvN12VOaMuTk+xDFpnlMOZ5DQi
 HMh7LbF5v1R2Fe+h1q
X-Received: by 2002:a17:907:96a7:b0:c56:b7ff:10a8 with SMTP id
 a640c23a62f3a-c59ea931b01mr1929956566b.41.1798762604153; Thu, 31 Dec 2026
 16:16:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261231235923.18841-1-operatingsystemsdepression@gmail.com>
 <20261231235923.18841-3-operatingsystemsdepression@gmail.com>
 <sashiko-outbox-294335@kernel.org>
In-Reply-To: <sashiko-outbox-294335@kernel.org>
From: Gabriel Gama <operatingsystemsdepression@gmail.com>
Date: Thu, 31 Dec 2026 21:16:33 -0300
X-Gm-Features: Aa3M54p751iI4Y-zcAyBse2ou77BX4uuL6KSqvKXjabl0h6X3ccwasSZOD_HrQQ
Message-ID: <CAFGNeahQo_qxTvPo8sBL9xHW3a7rO3dh=pNfoy_dCYGP_a0Keg@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/gma500: Register passive Poulsbo video decoder
 resource
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="0000000000000e4de20663f70ef1"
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
X-Spam-Status: No, score=0.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000000e4de20663f70ef1
Content-Type: text/plain; charset="UTF-8"

This patch is in preparation for a larger series adding native H.264
hardware video decoding support for Poulsbo. The V4L2 consumer is currently
under development!

Thanks!

--0000000000000e4de20663f70ef1
Content-Type: text/html; charset="UTF-8"

<div dir="auto"><p><br></p>
<p>This patch is in preparation for a larger series adding native H.264 hardware video decoding support for Poulsbo. The V4L2 consumer is currently under development!</p><p>Thanks!</p></div>

--0000000000000e4de20663f70ef1--
