Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F06C60A2611
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 19:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=adKnALno
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6CF0310EB4C;
	Thu,  3 Dec 2026 19:36:54 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E7E610E533
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:36:48 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso174511f8f.2
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:36:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796326606; x=1796931406; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ShKGuKQqO6ogBglLeEd2Yp2eYiG1soB6ULR8U0nVQTk=;
 b=adKnALno04Rxr+PerEOLFQ2a+y6m5Fnc/ptYOnCIixDHLGU//PAf3SoJJntCiFZe1m
 QNM5f+/QuT4RdltwDni+35IzfVS4AyvicCRsaHghmbqu9L0lycbUwpalCjtbzW6iwZUD
 O2mkuQKgHlKD4uNXSb70Toez+JMjHv4OtALKEcJpiPmchrUcSQ7wBO6zSdFo+U4wU4JM
 DP6U2siqATPiIHJuFyQPCresbyO47nmu2m/0w8RMIUB9mQor5tKyEw5d9VFc1cxoJaWt
 tfW3R8YTCcJm8LbLETaecmwFaaQHehnxPzSAuWv/D/nIZTWfFBxQogAaDb3XL7mZg5BH
 l05g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796326606; x=1796931406;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ShKGuKQqO6ogBglLeEd2Yp2eYiG1soB6ULR8U0nVQTk=;
 b=popoExqJxQk7YCDZbZ0r9TkH6ZsEfvtUfeYxX6Uk77eoDIXhEBxrocTMewrsJXlP9a
 Y8RmLKRscekmR3Ge3A69nyRemLxjSKL4tftqmhItqj8H0EESwbsvuomCS8K1N0HuLSDt
 14jK6UhhqSzphdT8kDsfjirL7Cq7JtF4wYKAKk1CfcmEwT90nvuZOUtYlaZrr+KQmPpI
 ZoRxEZgCkztLYiEc0W8nlTgcr66U5AzHPYktnq5vs3MsVZE8KdzJXU02ncya/Mf/uJOr
 ZGBLWCpRL9cMK6Wjdhh8ZxPToduD+q5g1Jot3+2UUWAzLjAiCn+Eaf8KpxEsougXT7ko
 gZTw==
X-Forwarded-Encrypted: i=1;
 AL+hErEtKVfNQHStFahVJnHs2IsinirvnKl7nSLXi5MnZg74ZqSsdErFbGRJJ62AgsVKqDrHyNwqn+bromI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/tG2CN4kEgmNLz56PDt5ziXLR2U4rdngrc66BcH8e2sXr6f1eH
 fZu/24hfB1KuXL3SSCRSWb++58EruWuhkDiwP9j4GdcMu1vZqJyHd589ImZo9yKh/zM=
X-Gm-Gg: AZFdTZdPZ5dQHnvDqcAbH2YkTYlHO8/H+d3yMrvYe1C/pbEFZ5rNYsIJ5LIqmRhST4c
 ThS8A2xnPRmzbU38SxtG9px2TlhEwHKFB4MIpjQYV3QL5wXzZFDD2SVYCSbLnSG6jG68AIowldU
 +rcGnfF1LjZNT00UOKwqottQtVpgvOGb9UPcp71A+u+D/EvhYijHcj0ZibQC+Y1o28tV85zZc3d
 O14081dVUwC8cSWAuL4nG66tew+p0DabTnFp8pAmKGE6MHBUMH5W/ZeBKsVkYjcQNYQBDlpq+KJ
 hf8VLfj0ec6r3pGWykcCYTTzOCPjfdQCzue6P4FRdqMTGPNBZ5FyCvDPxN93AVyI+s6cIHzv9ij
 B8IVxg9mftnyy6SLN1h77LwJZ+HxI8gDZkWXU51d9hvhq645ldKk0dC4EKJVcN3rQeGydx2TAC9
 NncmWQVXwA50NwdSOkupD8xrAcZ1/t0wtbX2tQ3QqRfjWi11UacJX4yTCx9o3jyIvspgiVpWcwm
 Hr5POLhCLVHu9x1q4yVHRPCVgCOYg6AzWiQTKaJsN+z1xjDzCyHWZkkgkTwbz6UtP4H+UjrUOes
 ypWvgs1iUK55z6UkPuKN2m7Sdu4rglfN3WC/NHmtFT86rwfxqw==
X-Received: by 2002:a05:600c:5246:b0:4bb:6de4:2f7c with SMTP id
 5b1f17b1804b1-4bb8881c5bdmr890600465e9.20.1796326606421; 
 Thu, 03 Dec 2026 11:36:46 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe008d0c8sm105223395e9.6.2026.12.03.11.36.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 11:36:46 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Jessica Zhang <jesszhan0024@gmail.com>, 
 Icenowy Zheng <zhengxingda@iscas.ac.cn>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261102140524.1544755-1-zhengxingda@iscas.ac.cn>
References: <20261102140524.1544755-1-zhengxingda@iscas.ac.cn>
Subject: Re: [PATCH v2] drm/panel: ilitek-ili9881c: add Mingjun
 MJ070BI30IA2
Message-Id: <179632660581.1541542.3362741527145655634.b4-ty@b4>
Date: Thu, 03 Dec 2026 20:36:45 +0100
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

On Mon, 02 Nov 2026 22:05:24 +0800, Icenowy Zheng wrote:
> Mingjun MJ070BI30IA2 is a 7" MIPI DSI LCD panel used by Lichee Console
> 4A, with a initialization sequence matching the pattern of Ilitek
> ILI9881C driver chip.
> 
> Add it to the driver for ILI9881C-based panels.
> 
> As the sequence provided by Sipeed is captured with a logic analyzer,
> some values are obviously wrong and I patched them with other panels'
> sequence as reference. This fixes a weird problem that the liquid
> crystal gets DC polarized when the panel enters sleep mode, and I am
> grateful to Sashiko for pointing this out.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[1/1] drm/panel: ilitek-ili9881c: add Mingjun MJ070BI30IA2
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/86808ff9b455051f8f9d1191a0ef6ca12ebfb4d2

-- 
Neil

