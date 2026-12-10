Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD68606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKNRnZ5T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 191DF10E160;
	Thu, 10 Dec 2026 17:49:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 89BB410ED7C
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 17:49:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 44D0F45DE2;
 Thu, 10 Dec 2026 17:49:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1AE71F00A04;
 Thu, 10 Dec 2026 17:49:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796924958;
 bh=CUAxGy3GmWuRjvnOP8zIlCanNFVzprRHuSPTDOebn7Y=;
 h=Date:From:To:Cc:In-Reply-To:References:Subject;
 b=nKNRnZ5TtzwtiIjPLi3JWS0R5PseRaDzAsKVdp60eynoyOkwDuly82jrKkMpRV9O2
 reVGfQKAPEN5xC8j6HuCAOJZvpzODl2GsAQ5M1ssD3YpuF3AyIRbtTaoQenX+FLodC
 bvhmwFIEZjMxNH52Jmwnz/oV4yMc1Y03t0ZVbDTdQ/yUogaq3/EV2UWimkBCtkSn+S
 2LdjWhvOjKYlJVp9YrB2Ex/mfUv0VpkvMvAfrybGA9n+xY1GHMn0Cj4QXpgArGkpk6
 tu6aQH8XxsAV60I5aXXQBnPBbU8tjGrVMVILFTsRaiuptOevYmQ8L4hR0t8dGlzKmG
 AdeE++vSg5VNQ==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
 by mailfauth.ams.internal (Postfix) with ESMTP id 07F54198003A;
 Thu, 10 Dec 2026 12:49:15 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
 by ams-compute-02.internal (MEProxy); Thu, 10 Dec 2026 12:49:15 -0500
X-ME-Sender: <xms:F-Yaa-ZduZG9aqereVWo_QFEw2ozoAUVWfE4Yr02i636RXw5Tu01KQ>
 <xme:F-Yaa8Ny4HW6JDLz4eTH9znFUaKX1HPjlIk4D6eUqCCzmJrsRJQtYVuFZVqAUu7Tq
 naZ89SRsBT_6f35dSnRb3LMd3PWHx42uvUG5bM5rP05mMu1WsIVZJdd>
X-ME-Proxy-Cause: dmFkZTFKhrSy0KXMwYHOLritgXjHYRTwI5jOcNxfifSgHghk188Re3IIff62WwRkj0SCMa
 QbIO7EtvOq5G76UeIjxJRlepQnFWnh1RZNcGZKkwnueHTZPLpLMNo1oWsbe+ezISnT1JB6
 JtNBcXhrMIMvkrFPc/Lwemp8fknKHhOpjtktEhgCrW6US/vsRVPnA+NgN9M/nfWY8F1Loq
 GsCDKWC7JEdrl+zQsYuegtDy445Q7od3ps4UWpi/ADkL91ZBLU5RSyTCXOZcQLPnM1EZeP
 X/e7ag8w0Nlg2HsVuBqRsS6jBeqieBLjfeY7xYnJgP1RwOZFLPuk5PWqZPfnYRklpSDoCG
 jgscHWre5poBypR/B8Q7VUkjLK2Q9NNaSoMspenTxmXEiKocb0igySTPNE2RzOVXVv9MbD
 Fs7ZZ6qF5rmoMKNlhoHPenahfrWgbqM2hACAA/aFCY0YfXnRhwQ3qhX6msLLKjdJtn0Pe4
 teXfWhHMR0X6uPmbvqvIq7vyhCnuG8RE40K3nLykMyN8Ow/Ou0kWIweltXvQyZErsRUYtk
 TiXi70WqlEeVrbd4Sou0Zl2aD2zrrgCuPHVOro+slyLQ0h2W0DtbHfT5LDHq06IMjW5vkd
 Hctf45t99rPMh4XAz+Vz3SYCLSaEAuoMmmCZ8i/r6vlGOGAe4dzlIIGm6zxw
X-ME-Proxy: <xmx:GuYaa_7cA5koZRVzRAR3XEYHAH9KZBUr6NNwM0jotx_wnNtBEtYMiA>
 <xmx:G-YaawybXHn6Kc7CYliyEb6GiAQh1n1x_2JjHK2FgJlU13OBfWoYlA>
 <xmx:G-Yaax-z3j_iouo6NjUk-IUKJNF6RFpbqdQGIzlL5T-uxT_g2QrJMA>
 <xmx:G-Yaa0EIx5zvzdmZOv7McmKrDc_LwHuLoZ7au-8XrHBwAlxyK4dPFA>
 <xmx:G-Yaa7CigAfAsSO4UFdKGDSH_9SZ0dWZiJaGqNvTy66ZlNsIA3qM4y39>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
 id 76202F80093; Thu, 10 Dec 2026 12:49:11 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:48:50 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Mikhail Rudenko" <xyzzy@yandex-team.ru>,
 "Ilias Apalodimas" <ilias.apalodimas@linaro.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>,
 "Javier Martinez Canillas" <javierm@redhat.com>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>,
 "Maxime Ripard" <mripard@kernel.org>, "David Airlie" <airlied@gmail.com>,
 "Simona Vetter" <simona@ffwll.ch>, "Peter Jones" <pjones@redhat.com>,
 "Helge Deller" <deller@gmx.de>, "Hans de Goede" <hansg@kernel.org>,
 "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, 
 "Randy Dunlap" <rdunlap@infradead.org>
Cc: linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-doc@vger.kernel.org
Message-Id: <306859a9-e548-4939-9130-7f1d0adc8251@app.fastmail.com>
In-Reply-To: <20261210-efi-earlycon-v3-3-126a3425417c@yandex-team.ru>
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-3-126a3425417c@yandex-team.ru>
Subject: Re: [PATCH v3 3/3] video: aperture: hand off EFI earlycon on aperture
 ackquisition
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On Thu, 10 Dec 2026, at 18:41, Mikhail Rudenko wrote:
> With keep_bootcon, EFI earlycon can keep writing to the firmware
> framebuffer while a graphics driver takes over. Add a handoff option
> that unregisters it after framebuffer/drm device successfully acquires
> its aperture or when a conflicting-device removal helper is
> called. The option opt-in, default behavior is preserved.
>
> When handoff option is effective, unregister the EFI earlycon when a
> graphics device driver ackquires aperture (unless it was unregistered
> earlier).
>

Why would we ever want non-handoff behavior? Shouldn't we just do this
by default?

(note that this is a question, not an invitation to respin the series
with that change without any discussion whatsoever)

