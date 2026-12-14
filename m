Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B626606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p7P9Q15Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 55D2910F8A6;
	Mon, 14 Dec 2026 17:24:52 +0000 (UTC)
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com
 [74.125.82.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0386B10E356
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 12:32:47 +0000 (UTC)
Received: by mail-dy1-f177.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso8551927eec.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 04:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797251566; x=1797856366; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LDa8tJnfZQUuGMODaQmYgiH/Uabg2UUy1T3kVtnBBko=;
 b=p7P9Q15QGAC2DANPi1ESdOEv7pcgR5Y7BzGZQNgnfmU90pjO7ufN0o/jyvYjZopVhq
 mFtYuHttJFbJjZrSbs4ZerBqjrIMoGpWIuIgx1lyFzJnRwopLN7k7kuebyj3emXGLiX3
 S9yovLsL9JVzW8ZytpqyPT2kHuRCjd0e6TYXFVqB1eCMQ/64sFuUBEBO78JEIEs8stQs
 KzzGzEpV2EHVhwe6aRaFX4Lk83yGiM1oxX4fICYg3CU6bwlvGBPDsJXf7K8mueEVWGyI
 /IR+IDc/qaoeDvHTJiEducoyMgsGrLuZy+QTLWrYQSUbmgvsOz2gWz2AlYzvV7WYZVsv
 wW/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797251566; x=1797856366;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LDa8tJnfZQUuGMODaQmYgiH/Uabg2UUy1T3kVtnBBko=;
 b=UIUnX+zEOkb7kZ0c7vz0pc03Zr118x40tuIv8VptKua7jc2hCsdVDmQfwXVjPlnz+q
 3t8B+04CzOkPKYkeym5RNRzvbeDXUg99SSw2ggboCTaVHaUs1vNS1oNaFyQvK7tWz1Kj
 MhPQRJ5noezwd7f+/FFAImISUMtfvnzbn71b8AXbpMMqfpOLXpeKk7hsS766fA81choX
 A3ABFEB88sI1lECORFY2mGoiJheMWtOn532/SrM3oRufzRmhh604KGsWmxzgToDqFHi6
 4ZsT1oPHlL7h8J4IrVdJn6PHMlCvuACpYQwEGiEau06u9NUf0a8rSGo6gPemUNYGNLsO
 UtCg==
X-Forwarded-Encrypted: i=1;
 AL+hErGx/H8hFELLBtlNyUFOJ0OXfy6rA64Tr8pOhbmACBLeVNUjt3YL5puGWsDLUo5AvhwGYgQbr75C5Hw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGQBOhS3/YeRaDxsGULOs3LvZ5OafmEX+84T7jWRrPNGS6y3zWS
 lOsgm3i2jTheIi7+Yz1cWhhfXpBd/uiP9MSECO+D1jGG0BYocY3ZMREX
X-Gm-Gg: AZFdTZfbW5MNbjF6s3e9YWU11FcvZJ5h850hv098znnBJuGXY3oJI/r9fA7Ym2peX04
 LSO6D4PfeCug0D2wVm/b6/HzbXbjdkaBYroCosDDaNKhw4087pG2MCIwJvJcOQ1g02YWP/zxcLY
 VHG9+L8d3AOrSyIHaGIYVnd1ooHFuBBW3g4bIbFw68+FKtiigjV7cz3cFhLp/ODyDvQhir2rTZk
 QJ850NQKxPupiqE6aICTzCiRymjjApHeSxA06cG7EOGk4mA63sCvckursMXyJFH7ISBe9kBMktz
 kFrZbU4VCs3NI0rMHtbn4mIvTitoV5/FoKEPmVhbUNKBkJ8hB+BbyEzRu3PyJ5W64oV1D3JPukN
 sfvQazngWsvVwSVyq86LXAq6+UwOS9fUpRgOVTOuVB7xUkNVpGIslU7bWmIfj0lI/cQU+OV/9nq
 Eshyic0qLKkjL+w8B/iEYrOKMsSwoN1zPz5MaZUvpCfVjUR14F2Bv7ha1ZoaPMNEBASkr6BBxVu
 FNoyubXhEvIh0cklY6wUTTV9jnlEIQ+ZLX9bHCnGVYhuzTNIff2WQpGULM5+TagFdHT1/F/5vNv
 +RgHeaBF73JmoBtgXWleEYWVeCT5OQD6t1VLsyUTtWc3zqeuZHqj/eWPN6gLT3bv26caMwwHzKU
 =
X-Received: by 2002:a05:7300:2215:b0:381:3a24:1be2 with SMTP id
 5a478bee46e88-389fc90905dmr7844822eec.13.1797251566201; 
 Mon, 14 Dec 2026 04:32:46 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76daffdsm31531636eec.19.2026.12.14.04.32.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 04:32:45 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Igor Paunovic <royalnet026@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Robert Foss <rfoss@kernel.org>, Sidong Yang <sidong.yang@furiosa.ai>,
 Diederik de Haas <diederik@cknow-tech.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Nicolas Dufresne <nicolas@ndufresne.ca>,
 Jonas Karlman <jonas@kwiboo.se>, Guangshuo Li <lgs201920130244@gmail.com>,
 =?utf-8?q?H=C3=BCseyin_BIYIK?= <boogiepop@gmx.com>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 09/11] accel/rocket: add devfreq support
Date: Mon, 14 Dec 2026 12:32:28 +0000
Message-ID: <20261214123230.1896182-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260922080114.44662-10-royalnet026@gmail.com>
References: <20260922080114.44662-1-royalnet026@gmail.com>
 <20260922080114.44662-10-royalnet026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Igor,

On an RK3588 laptop with mainline TF-A v2.16.0, on v7.4-rc6 with the
series (two hunks of this one moved by hand, see my reply to the
cover): userspace OPPs 200 to 800 MHz, MobileNetV1 13.46 -> 6.79 ms,
the CRU selector on the PVTPLL above 200 MHz, the same output at every
OPP; simple_ondemand up and down with three processes, no reset. With
one process it stayed at 200 MHz (the default 50/10 thresholds; on
your Q2 in the cover reply). I know v3 will change this patch
(Sidong's point on the init error); your call whether the tag carries.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, up to 800 MHz

Thanks,
Weihong
