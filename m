Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9FE606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=Fzpgl4+F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8AA0E11207A;
	Tue, 15 Dec 2026 15:43:12 +0000 (UTC)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com
 [74.125.82.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 00D95112070
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:43:05 +0000 (UTC)
Received: by mail-dy1-f173.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so1601906eec.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 07:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=furiosa.ai; s=google; t=1797349385; x=1797954185; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZEE1NXJM8PQJDrXm1Qob1/n3/kPfMaOdWEz7rbYL+iI=;
 b=Fzpgl4+FG/xinNd+lLOhqBiJ1GaTS61UNhYW7wUw1M9upjfeD4P0qamvqfmFCuGQMM
 fJipiy4t4bJEYAAwt0iEc3m7Z2mVAzKZpU57/3uADme77R7S4Cnb12HXLxdhfKA4Yzaw
 i3Q+jbm27xdTVUrFz6hT1n8C1KnHfaWmDjZjc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797349385; x=1797954185;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZEE1NXJM8PQJDrXm1Qob1/n3/kPfMaOdWEz7rbYL+iI=;
 b=2ms8z9mZ4QtKIcKlMnDYdb/azVaXYhb1pcG9DmMmV3fPQnKHS5ew1UEOezAwlihocP
 hnq42KQ6XFbCgV8UcojLFMQ2hayJ5XjlB26HQLFQbaS/tLVHeaoEmbGBUrComBMuyj9d
 S/WTEOdqAnUSHgQIoJ/7Ovh+kRb7GQRK0lW1YNgbyxs4Agu29YC2xI0W/rcqQlSQxzdb
 2yzMSS013eZ2zBf9dDv8AQXdIB6eZF+pOBSz/E/04g1tAzfTKj5uyxYJ0pjpkb38WzsG
 Z9bit2RAAZafLTqoD6FSeVcZUG3e/bKxEYSgmo7VDnGRUqOIhET7SGcSizAbl4XsIJZo
 GWzw==
X-Forwarded-Encrypted: i=1;
 AL+hErFlvyjoqeaeflNW7jOekOmGhd9u+vnv1K278AksUnQYYwfCc4n0W8bHn3l328fbzheNrmhSTNPKkqQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEairpsPYNh/NGDW/n7KxBIgI05yBH9C4I7uHmxQ9fMjXkP3tNO
 p4uPYxzt/7MwXQaJqasuqc9U9kEXiXEfB5djOB9k/Ve0q4HSFpMZJVV650fXFI1QNDI=
X-Gm-Gg: AZFdTZfA+Oc1rTUCV/TAH/TcF8399vXcRjFvYhOAqCZulwhphC/kFALLRv9xReJhdGl
 DP1vMYAwNj2E+fuFEyP+kKJaZChzjWQiVm1W9RJxW2xZn8ufTbAPCQhSZzJkEhk5nEim5K6eMup
 pTX5x1Kv6z50ydUvr2KNeCsns+8VlCGXJfUn9HifpY5Ia/ueSB1cGiVP48KB8fZG1lfs4jLAPas
 JWhH9TxR7AQoASboByGtAv58xrr4gfeVVS6ofJJ/TgNHqAESOdnCu5vZADxANF1ZVgKtBkTAg5k
 vttQHbH8tLiGkcsxkXbqxrLQCQ+NPqYRDsJfRyUaCXSGh4QUZy1Cp+bnPlS9TRefZ7RUVPQkX6G
 s1PL560w0e57P3NztpXdhMRN6sf+jSsM1kRUZHFiQYVAlJbY0wOGLTZfX/GpzgPlk5JReij1ueD
 hUlkJLMOV1jp9bDJPwBkjNVadfJSaoQau2KZP4Ol7HskAicHT1IAImhyjROFw4TSU0/oY64ME4s
 Wb1SE/DWzFiM+/hiYjpsEk4+nO0FFS0L0dEw6KVi3nckdgZd5wVdH3ggoKN6DbMsiCfgyzFdxko
 hJheeYsQHzOtadN9Ut7BHQCFPwynWQW46r66siNyeAc0PSimmXt9U+Uy3UZa82sDf+PdsOZUyr9
 GARZnHPdM5L2wBeiZa8y8QGcdHeuaFckivA==
X-Received: by 2002:a05:693c:2295:b0:386:548e:e533 with SMTP id
 5a478bee46e88-38a40ac4d36mr3456793eec.18.1797349385190; 
 Tue, 15 Dec 2026 07:43:05 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a417b1343sm5136988eec.3.2026.12.15.07.43.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:43:04 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Haoming Gao <Naixumogu@whut.edu.cn>, Hu Xinyao <huxinyao@kylinsec.com.cn>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] accel/rocket: Fix BO creation and prep_bo handling
Date: Wed, 16 Dec 2026 00:42:17 +0900
Message-ID: <20261215154218.1035635-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215113615.2018174-1-weihong.guan@gmail.com>
References: <20261204174009.274509-1-sidong.yang@furiosa.ai>
 <20261215113615.2018174-1-weihong.guan@gmail.com>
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 11:36:12AM +0000, Weihong Guan wrote:
> Hi Sidong,
>
> Tested on an RK3588 laptop on v7.4-rc6, where the series applies as is,
> stock rocket.ko and this series swapped with rmmod/insmod in one boot,
> Mesa 26.3.1 Teflon.

[...]

> Tested-by: Weihong Guan <weihong.guan@gmail.com>

Thanks for testing!
