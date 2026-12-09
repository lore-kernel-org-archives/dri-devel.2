Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC32E606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 22:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a-marquet.fr header.i=@a-marquet.fr header.a=rsa-sha256 header.s=gm1 header.b=WMZeA58j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2FDB3112717;
	Wed,  9 Dec 2026 22:11:36 +0000 (UTC)
Received: from relay5-d.mail.gandi.net (relay5-d.mail.gandi.net
 [217.70.183.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF36210ECB5
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 22:11:29 +0000 (UTC)
Received: by mail.gandi.net (Postfix) with ESMTPSA id 4E28F42B32;
 Wed,  9 Dec 2026 22:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a-marquet.fr;
 s=gm1; t=1796854287;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=WWdWDBXASP9xaV+I4+tMlU9b6CITKmWdjxnTkLiyAMA=;
 b=WMZeA58jTb0cHp8yI49NgUFlRUHfTYgt+g8Iqx75tEPAw60NIyxoxhSR3PtCwaRq2vyjKt
 GTLawOH6/A9xxEQ3enaa+WNRJmOcOebD774BPxl/0dEB1J7b6K5PTJ1tQizb1zzX2csVP7
 URis2MMN8XeG2y8t+QlNiFbEvh1ef7ocR0J3JIlvFiOxoHUx6MatMUdMm3TSaLZ7cIg2pn
 OZQhNfCWYcxyEf5mor5/k9S1PVB2ebI5LGVjw1ouS7IuMxigrOyouv/bx78+TS5Iq2RWLd
 XAqhirx4UEnoqROwM6wLekZtwnu7o/BjNpgYVH7MY/2ogf5KQkxtKR354WZtwA==
Date: Wed, 9 Dec 2026 23:11:23 +0100
From: Alexandre Marquet <tb@a-marquet.fr>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2 2/4] drm/exynos: exynos_dp: change poweron/off to
 encoder enable/disable
Message-ID: <axnSC57jccI-6Hyu@laptop-218>
References: <20261206-drm-misc-next-manta-auxbus-v2-0-390b739ce0db@a-marquet.fr>
 <20261206-drm-misc-next-manta-auxbus-v2-2-390b739ce0db@a-marquet.fr>
 <sashiko-outbox-252013@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-252013@kernel.org>
X-GND-Sasl: tb@a-marquet.fr
X-GND-State: clean
X-GND-Score: 0
X-GND-Cause: dmFkZTGnaC4bSvZWIajRXSmLGUyo/zMhL198n1mgi7KqoNOLMJfitd6HcljywXqmKMe8S47Ruxq7H0r6YpRLZoaiH5mC39HQJAUXzYkKQHddBfo47FYZWyh8btWah9WewWQKwyuxJ455UmizPY/DwDyhjAaFg1cdTewghcgEuCTTW+Av5MPPRC1nCUOVNpcs239SuQVIm39WFNkAoJw4eSClccICE0dtsMFQqdj1Ph0Mn02xshCIlpYd3uMKFzeLbd1+zYaeiEsAem98NzxViL0vM17Msxh0+W1zxgj4Pfs8ozNIJTUFRXQ2kBqWt4pTYQy4CzVSeLcBpWgk+x24YL3xkzKDLB5g9OU6zPP8b00a7jGRQPfpPQBB2daxUaZnNzOfKja7jxJvpal0KoVJnXGYqK+caUEBmDM266Dve9vDCjVKkc9tePNMAfb7PJBigMqFgoa+k1Xeh5yHQAZwFC0BTJiR4TpF/ysYXd3Bd6InqUIdg4SLlUfKdlZr9v5Df2MCPTZjCpuzFQVoBvLfgJr55nUQJtGGI/cTF6Q2tMOGx/sHgwSYGYKrG4NTO/ggbLoxDHs+dAgIm1fz7K5OZ7rmSBVFtE5FssT1NWK99uF0B3qOKTG7RI0NhSQdtvhr4t6KqvQBmUt9uC6Gmr2joh7ef+5FEEQBt2V1qjmEdxgntjU8Xw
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le Sat, Dec 05, 2026 at 11:57:41PM +0000, sashiko-bot@kernel.org a écrit :
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:

It seems that all of that is covered in Marek Szyprowski's patch [1]:

> - [Low] drm/exynos: exynos_dp: missing Fixes trailer for regression fix

 - it includes:
Fixes: 3424e3a4f844 ("drm: bridge: analogix/dp: split exynos dp driver to bridge directory")
Fixes: 73f613908eb1 ("drm/bridge: analogix_dp: move platform and PHY power handling into runtime PM")

> - [Low] drm/exynos: exynos_dp: inaccurate commit message failure site
>   and clock name

 - it better describes the failure and how it unfolds, and is more
 accurate on which clock is enabled (pipe clock);

> - [Low] drm/exynos: exynos_dp: unused to_dp() macro left behind

 - it removes this macro.

> [...]

In view of all that, I would like to withdraw this patch proposal.

[1] https://lore.kernel.org/all/20261119223843.3694307-1-m.szyprowski@samsung.com/

Best regards,
--
Alexandre Marquet.
