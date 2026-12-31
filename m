Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B14B606A685
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 14:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=plJWt+Or
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA76210E37C;
	Thu, 31 Dec 2026 14:03:35 +0000 (UTC)
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com
 [74.125.82.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 357AE10E37C
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 14:03:30 +0000 (UTC)
Received: by mail-dy1-f175.google.com with SMTP id
 5a478bee46e88-38a2a394335so10782317eec.1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 06:03:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=furiosa.ai; s=google; t=1798725809; x=1799330609; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IFY87zM/WIRZ7LSzE1VU07tyTfJrhrjaBkhgNjzPFPk=;
 b=plJWt+OrRuUEO/L8fDdUpyeYJzhOVLUJZ6PawvoX1y6gzQLTJ0rVB+aJjvrI8SYr7W
 eKlRsUQoWD+D8e0ikEfAQxUrmTFW94doltOykGvwgiUvtfY4vsgoi1TatgSW37E3ZwCF
 yhVzUM+0olwCPJslen6m4GM7EIpBDvyKt4TB8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798725809; x=1799330609;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IFY87zM/WIRZ7LSzE1VU07tyTfJrhrjaBkhgNjzPFPk=;
 b=Mp3NPlNcQ+vRs9vOti0OzslA97qNRx9gKed/3l5X79yDUL0TjTYmKKCM0vZokbKkMD
 nyOFSGo/7Irl0neS6UEPl81VSPW0p4G705I07f4XLw7euydZJ41TiNXBcWvL/tGmyEG6
 a0JsMm32IS7GnryUSPSB0BbB4gcnVDoQgqTkryebWtJ7ygFfyU7rF75WG7Zr70zibGN/
 2cZX/U4kiAVPqKYz60EZ2MyMR5o/0G6GwwSyl0JBZAvB6V7hmj7+rygbZg0VqilVHU68
 +TKkD3nsBFlMCAvogw5fBygjYCAzUCI+6rsTVrZKMctDeeODkv+OBpyJh2Kk/lB4ymP9
 yhMA==
X-Forwarded-Encrypted: i=1;
 AL+hErHedzRh28p/GUSNe4eK6SLla8+o7BVWJhhjP9K6nKPc2/c76atg4fMUkxnbqC39JVbK1emTHo0f6Xs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEcYk/RKr6pZ2saTXv4WXTD7yS3TRJF0fM0V5o7lr5Goo0a34pD
 jDCTQkKGzNyl8MDE2JjvslpRz0gLsckF0pFOx0CEWPQCh9nhaMQx4M4fZ8ZSOduMMbw=
X-Gm-Gg: AZFdTZd9ZKBm+IrnxQ78hmggLYbv/vJg6LSO12OONi/bDZcicQr5R781T0CLn0NGIPL
 Pix6dDDLv+qkLOc9o+ne6cir6hqdiNHJG2q+TYFZIQNV/yq/xNNfV4ZXKpnM6Epp4AbTU5qJv0A
 Ny9ZgSi3L4wkMm9874ro/mAqdQce6Nw0mwTOmOzFocS80q4S6FjIm5fLwwOmv1Bs9RZ7g9k6B6J
 ebkTyEjX/2BaBzBfcjDs5GntYVTmEMq/4Mtdyy6wuhoSMF0oPfw3gR55ID2KfZ2acn5NrrQnhmG
 X2GSi0vWAsnKuUUxYlOqTMAiK+jfqPxwlZxqSkxQI5eWRiOmZ6X980ulr8cUrxPzFm7X4/Shb22
 uOBiJR8TPoHpU/72amwtQFdqMvuPuhxiTduR5KUtt03k8hx+pwOW5Qv/3U3wgnlZmH5oInqRcdd
 H8+RbJLpcdrYN++odjE+wR/8Cs8EnlI+v5TjMwD3cxSROaOFU0yXtFQgkw4jOkwvTIii9Ba/fnq
 lReTGLopVDkdxuaX2ngdxHnTw+oFspFDfQaTisTBHr4QhZ71Okp+dla6mrYyfagXjxpn9lJA2t8
 Py8RRwonGoEFdFI2oDdH+DybI1s4xd909774r1HjTyPxtJPYxAkU7PHJXfQgtUzzs2taH4TA/Jp
 hWbTA7pvkG3Lqi/V5esRp8tZOUPje2Ek+iw==
X-Received: by 2002:a05:7300:3082:b0:38d:ee1:4198 with SMTP id
 5a478bee46e88-38d0ee1461bmr40544971eec.22.1798725809257; 
 Thu, 31 Dec 2026 06:03:29 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d267a474csm71835047eec.22.2026.12.31.06.03.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 06:03:28 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Utsav Balar <utsavbalar1231@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>, Igor Paunovic <royalnet026@gmail.com>,
 Arun Iyengar <aiyengar1990@gmail.com>, Gyeyoung Baek <gye976@gmail.com>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/rocket: Tear the device down after the devres of
 the last core
Date: Thu, 31 Dec 2026 23:03:09 +0900
Message-ID: <20261231140309.521956-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230104711.12a127184be9-utsavbalar1231@gmail.com>
References: <20261230104711.12a127184be9-utsavbalar1231@gmail.com>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 04:17:17PM +0530, Utsav Balar wrote:
> +static void rocket_release_device(void *data)
> +{
> +	if (rdev->num_cores > 0)
> +		return;

The ordering looks right to me. This overlaps with two pending patches:

Arun's "Serialise core probe and removal" [1] changes the same code but
does not fix this bug. On top of it, this function has to take
rocket_cores_lock as well. rocket_probe() already holds that lock, so
devm_add_action_or_reset() would then deadlock if it fails and calls the
action directly.

>  	ret = rocket_core_init(&rdev->cores[core]);
> -	if (ret) {
> +	if (ret)
>  		rdev->num_cores--;

My "Count a core only after it is initialized" [2] conflicts here too. It
increments num_cores only after rocket_core_init() succeeds, so with your
patch the error path can simply return ret.

[1] https://lore.kernel.org/all/20261206-rocket-fixes-v4-4-75a6279bce98@gmail.com/
[2] https://lore.kernel.org/all/20261206025407.560876-1-sidong.yang@furiosa.ai/

Thanks,
Sidong
