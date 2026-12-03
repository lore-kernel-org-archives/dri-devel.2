Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D17E60A380A
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 19:37:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BeF666ZB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 872A6112B54;
	Thu,  3 Dec 2026 19:37:00 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9968B10EB63
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:36:51 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso891655e9.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796326610; x=1796931410; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=H/pDpVcMYVNjkSl0+sUYf/qghyB/tGKm5D+9bCAHwV4=;
 b=BeF666ZBY5s3UrHBNPI1Iy1fW8MgXQrMLC2S4XmluhJAgrBwR1/ELU9LqfBClNy5gI
 hNdcSVMMCdFZ61PUJxsPZRtl+BpxwjqOyl/EqPP64w87NBpFVylxpS9oaackfUf4nMRm
 YbuGssQam9AaLTAp/jaKeZ71owvkHp5daKQwTs8nXabyn//Z8mWCLCdXgtjwg2s8+M/D
 ZMKvac0LxXESUue+0+rVPkF+3WOP8XSAGXJ8pNOBcO6rSzpmZr+BUCYtYXoDzs3eOge/
 Pn9qC2yb7ukDsk2doQ3O6i+mxPw8DhHKdvyFZqwI/IjgSp4/MRHik00e73a86hBnbd/y
 6j7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796326610; x=1796931410;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=H/pDpVcMYVNjkSl0+sUYf/qghyB/tGKm5D+9bCAHwV4=;
 b=pelsOqyXrBHoqfX3qJ5c1rY0gQymmYmwSNUR9aA8bx0ZwG7l/75JIpXxuHrbOvAQFm
 1e4UyjJpt4qZdy1ES0x4qFkf4JpOrwzQJAlMa4zu1S54lWwDZGUH/EM0O12ctNivyuSq
 n21BVrZLjHqmHRuJPMjXjzvzi8efyBKTl/zU3dke6S0tmkYd3kUboXGWN8dY0OU/u4jh
 X9cxkFwQth9htkrGpM+4ou/5BTKWs5x2eMZmTQ7I+IsTFscBeNftZhm9l7BzSXaaJbKq
 zMsNuujKlPANR9RUcpnUFAa7PaJPi4nvoP4PLTQAhqeh3m10IGSZZ/aoxsWfRte+pKj/
 JrXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEY/cHQfe+ofYABnLcovrweNLYYmrhs7QVashv8vl+GzlnGCNBampF3Tdykc/5QCFSZFYR+wnmGGIs=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8t4UAPMTj5curWr9dQaVTcnDwZYFiBfHZkpf0Q4d2N6ulFKCGR
 ec5DC3V67pNFMfkdmZX4XUofWlA2Y8hKClo0/bFOyfpcsojLv1FPlQw4J1AO0nBkiTY=
X-Gm-Gg: AZFdTZdXoF0XpEUC1cHayYdQ9HiFdvS9B3HvnzRLTyGGW5Xy4QLxGuTAT/pOo3mJjoS
 SmA0pUrZGKZ+/lA+NlUF1K3f5Rd06azNynIHFkUga6x2ou+aER7LFKVa7JSZGd+6nsUuMDIYKj/
 VmHCoUVCzYKdGEPjYtJt6akxdJg07JJnqdG0lT1PKMpteOV1qodw5rFAmOISWGoQY1SIkq7VcCz
 3+AxbUWdc2+vxhcVySqf0K74kBNWbADUEsO49282ahQt2CNOumLNMGllQ9+JEFcIIXoqCdKZjFN
 p67IY4x38S5ebPORXOqzu8hHAYMu+t91b559xFkRhLmjikVJpzvYElPL0xNGRreQ32p16dXhCqh
 XwIJwzgF8SQ4kruRt6xBxn89OhxORiVQ/FuOqkSkkdj6tr1s4yhPr78WKYpcpiaFKmwEFCEGJ6M
 ycdcG0z53kcbcb6d5lfgJI9L7986cO8Iz+gwNOhEc4AALodM1jJTG0VpujoUfM7WAAqF6MktKab
 JU6oPWlGkCQgDvlurcrDalkcZDqiuinXSBCpGN7mEJU8Ur6iBtZ82YouiduRFcsvY1QBPEkV2o6
 gRP4vdwL2JAw8ZnDURtlglEHqFCDwqWZLSTvBBTaroxZyR+pWg==
X-Received: by 2002:a05:600c:46d3:b0:4bb:6687:5394 with SMTP id
 5b1f17b1804b1-4bb888097b0mr928317125e9.9.1796326609855; 
 Thu, 03 Dec 2026 11:36:49 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe008d0c8sm105223395e9.6.2026.12.03.11.36.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 11:36:49 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jessica Zhang <jesszhan0024@gmail.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Nizat Mikayilli <nacht@dxdmail.cc>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <20261119-b4-ana38407-v2-0-bddc251bd43f@dxdmail.cc>
References: <20261119-b4-ana38407-v2-0-bddc251bd43f@dxdmail.cc>
Subject: Re: [PATCH v2 0/3] drm/panel: Add Anapass ANA38407 DDIC
Message-Id: <179632660915.1541542.15287340253369873833.b4-ty@b4>
Date: Thu, 03 Dec 2026 20:36:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, 19 Nov 2026 20:01:11 +0100, Nizat Mikayilli wrote:
> This series adds a driver for the Samsung AMSA10FA01, the 2560x1600
> AMOLED panel of the Samsung Galaxy Tab S9 Wi-Fi (SM8550). It is a
> command mode DSI panel with DSC, driven by an Anapass ANA38407 DDIC.
> The binding and driver are named after the DDIC.
> 
> Only the 120 Hz mode of panel revision D is supported. The init
> sequence comes from the vendor panel data, without the
> brightness-dependent gamma, HBM and ELVSS writes. A fixed delay
> replaces the vendor's wait on the TCON_RDY pin.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[1/3] dt-bindings: vendor-prefixes: Add Anapass
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/e958fa197d5a5c60ace67aa0aa5cd5cae8d709b1
[2/3] dt-bindings: display: panel: Document Anapass ANA38407 DDIC
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/175aac4cfd7755679732b78975e196ba1ed1b63a
[3/3] drm/panel: Add driver for Anapass ANA38407 DDIC
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/ca92eaa7e716b907be6d989a8c4d4e67db04b1f3

-- 
Neil

