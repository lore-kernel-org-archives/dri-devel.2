Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FEC606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=DcY48adw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 01CBD112073;
	Tue, 15 Dec 2026 15:43:23 +0000 (UTC)
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com
 [74.125.82.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E2C6E112077
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:43:08 +0000 (UTC)
Received: by mail-dy1-f171.google.com with SMTP id
 5a478bee46e88-386ab9ab619so1423066eec.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=furiosa.ai; s=google; t=1797349388; x=1797954188; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tbbtNBumGIX0NK3gzmmpWoOXFxRt6t683xpbR6168cA=;
 b=DcY48adwnFzhvdGLYjHVbfhMMPUMqIp7vJ5dx8yu4iGymctNNvzu5mrFvuqvPd7H8Z
 ZURmr9Klz+w+BXevHDBoGIkm4MLdqoU6sPvv4Fw/RrXG9aS3EA6WQ8oR/VXHDPzjCU0D
 DOkYu3ADRsSjLbrQa8ZIxRDUjAqkdg3jxguB0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797349388; x=1797954188;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tbbtNBumGIX0NK3gzmmpWoOXFxRt6t683xpbR6168cA=;
 b=qqI6HFhzXCphTdik4dupas+EBP8A4IaUJLEkSWyE3Z3DJJp0ynIBHv/TtquIbn1T2h
 ZOI4jChHTtPZfTY6OP8ZtZoHkzL2da7laDNm9aoInXotXqeuMGxZYjecsqtRLO5Uo4B0
 sKep5p6+uOF2bqhBDVTEHqj/ARucU3cRVDgDqtCqZhR6bmtnCp5T2ptXlJF38j/7kkYz
 RbNJz+g4Zh9OGUxfwlh2Ts0b3q7g/mrtbmCp9NPL3N467ecV/tSNuOeVmvC/GYKQktVu
 gbHgfMQ9GAeQYIdStiFtCybebhGxN3OTif288DzVToobtIl1PzAqvfRDcRUDoAabC7Vw
 Jnmg==
X-Forwarded-Encrypted: i=1;
 AL+hErGdWJCDtWVLPzSEusIZBmv1pmsk7ZATg5qHsKkX96uEqRxLLYTHHoeCGy9iEnjTdkaHdyXG94bUuNY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFJ7yBwxSGIYxXWyRcVDfFMsO3Y03ntSdQHRlF359K5atyQNb/i
 PasKbzHk7spTsuXkxkn4RNrIywrVe1HUmNpRoWL4dtNj4SOx0j/Tq2yM9U6NO9acZ54=
X-Gm-Gg: AZFdTZeZ/vNeSmifPssd7X3AmEoZ/2LQ/iWeDq19IkhhJXsLolNMg/qJnv2IDbL4uOG
 4WTDQ1bh81vWfry3GO3xSyAtj8Xq0fCQ7UAanSOdJa9CKnIXKlkUajSl22RG+TJKUNzBQi9aDWi
 Iv7ULyYJIfA377k7F8MAKncHEIU1CzVqXHVbYJR2GDhSRESwEXP39/zlBe/f0Qrs8s5N4fGzOzX
 ST62tSYeERLDYdbhNDEVP3ZdRbHFmceR7xNwFM4ziW5Xtwjk8UTipmCp0WRnUlvTOJUTEqBGuQP
 xW80F5zW1hrRKCwWKGHN+CURsRZHXomt+5vBQOTQHVBqyJOcBMYr4T4mS2acEXOl5SKlMfyNBou
 Q2QgmUL5yG/H042lEO67EnGKr6nBqYZG2vaWBro81JmJ/KfyEFCwzJz3WQZFDpsDtMmnrJTXvNn
 pg4hJdOz0QHFOC9keoYXofTL8tyQrLh5jA/pVhzyXerAW8e+Sik5FYojtx4RqjkFq92Y85+c5nv
 kdPoBN9HGRYqLsLyuG2LrHEwLPukSXBnuaQl5NTGh5NMJvsmk04pkCQmJXipsR1ca+6JW5GDLtH
 eXygx9gHSq7i7Wi8QsvGeV1RqqZjZYbyoNAbVHsngwyH+OSzwNp3VfSUK5N2iQg912QjK/UWpBO
 4ylK2Uxw3lzsD
X-Received: by 2002:a05:693c:8858:b0:381:a3bb:f945 with SMTP id
 5a478bee46e88-38a44756150mr1750352eec.22.1797349388121; 
 Tue, 15 Dec 2026 07:43:08 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a417b1343sm5136988eec.3.2026.12.15.07.43.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:43:07 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>,
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Gyeyoung Baek <gye976@gmail.com>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/rocket: Count a core only after it is initialized
Date: Wed, 16 Dec 2026 00:42:18 +0900
Message-ID: <20261215154218.1035635-2-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215113615.2018174-2-weihong.guan@gmail.com>
References: <20261206025407.560876-1-sidong.yang@furiosa.ai>
 <20261215113615.2018174-2-weihong.guan@gmail.com>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 11:36:13AM +0000, Weihong Guan wrote:
> The rocket_drv.c hunk doesn't apply to v7.4-rc6 or linux-next. There,
> rocket_probe() already has these two, which drm-misc-next doesn't have
> yet, so this will conflict with mainline:
>
>   97e48904cbdb ("accel/rocket: number the cores by devicetree position, not bind order")
>   349a91af66d6 ("accel/rocket: release the shared device's devres on teardown")

Thanks for testing. The patch is based on drm-misc-next. On mainline,
git am -3 resolves the conflict to the same change you made by hand.
