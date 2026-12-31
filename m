Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F6D606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 14:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZU96RVpN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5893A10E38C;
	Thu, 31 Dec 2026 14:06:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF4B410E38C
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 14:06:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A7CC944661;
 Thu, 31 Dec 2026 14:06:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECDCE1F000E4;
 Thu, 31 Dec 2026 14:06:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798725990;
 bh=ta3X0fP2vIL4qKVwOYb6K42kmvnYeOhr932ghSvPcB0=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=ZU96RVpNAu7ll5jr/78P33r1k5leSn2g9xpbkoXZhaiencPDINFyUq+1h1rX/Qwd5
 FYUiqoeboS4I5F2ZYmfs4f77IsaEDVRA/k5fijbbXj3JIEVivFCDJgAauP6OMVgKlC
 kF0YmV9do3teWbX6K5ROc8HJZ0e9N9ltZdl6ceCLJgT8uCqYAD5dz7oEUCglPKUhyh
 vUaNuSly9tredgORkoCTr3WRdGzU86+wr/+ig1cwoO5RouqTZJ6jgEkupXt8Vvi2Yz
 yzYcGpjcu9G6C32fwx4b6dolYaNMa/dEpKMVIK9lDe5lGuoEbG4oyIy0/7tLo8lBvP
 BS/ThX0SaL+iA==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
 by mailfauth.ams.internal (Postfix) with ESMTP id 76741198003A;
 Thu, 31 Dec 2026 09:06:28 -0500 (EST)
Received: from ams-frontend-01 ([10.64.2.36])
 by ams-compute-01.internal (MEProxy); Thu, 31 Dec 2026 09:06:28 -0500
X-ME-Sender: <xms:ZGE2a40yAm-i51XIsGr-dsrOK2wE45FbfhmaEYQvnNcymN_t93U_kA>
 <xme:ZGE2a2I1y00eYUwePSthtzBzg9vv2udcQfm3AhLunDCHHOlgzNCXbFcYiSa5BWrmn
 8UG1l8dg-1WsxFP1nNG9Wk_7Tc0UInx-WqlFEUpHir-_yCroe1rYA>
X-ME-Received: <xmr:ZGE2a7ie8T8z9O11qLp-Z4q7tba7GB0StbxPWKPOmjsi0WQTqn4VNlnFnjkncyaLW97j>
X-ME-Proxy-Cause: dmFkZTGAU36MLpeuvOVnuFs+wsYVg6TcHz+CWlcKQ6sQLqEnM86ldwSSNmeek5FdhmkNSy
 M6wiUC6Hm6ecICjTsnsH50njlS9wG1YNS3kIQ54+IV9rJgnCuac/WhEm0O6aLqHVfy6RU+
 lndzi5ocJFXNzsz6iA6hTqin7Gx8FM9FYteTVzyPrkBkfOQfPjP/gf/n/+zv8hKS5P4/MX
 6K/Qwz7LUyUWgQr1gurXlXwOa7/Oyr2paP1yyMxiKpO+UZowmiyHvObDzbNVXww1oz62bQ
 Ss+spynm13XE7R/+cIOff+Uo5n2XLNF1NB5FDAYAvs+5jGdEmWZ0LWz576XuHS5d0G0mdp
 lzI3/in3EGLak6EGl3mCqTxL+o7OAEonbrNw2pl9L+GNtX0vCEv7gzgi0ByPiSaiodPKtW
 SsNOCvdQC2w5h5CzkYmAsiq+WFTxK0v4uiJ6XedIaPVe9PLOWC0xqoq7b5Et0PLPOoH33J
 kB/TVeiP+oXzDhBNxLDwnyCUnbzUkGwzu8M7DK7MXkhaPD28OBla/BnijJxCA4Xj8jAwgh
 djuKcHlkyOQPimtJ3IRns1xAT3xYCslvdmGi21/JuVss/P2vLkAz3pLITPTjl2f0M2/i5m
 XxY6g9mw8Tuvnyidf+ZoJIF7vae5EEc6QawIh2ucM1mdMpUg4tLU8kmJkzaA
X-ME-Proxy: <xmx:ZGE2a-BbHAkk94VuVP9Kp1S0mIZ2gVJY_9BACNyJqW6QpFdnZjZ3hw>
 <xmx:ZGE2a17H3uE1QAc1Mthuctjf25xAxlwhSnnBzhEEc-30tjjfwyH5kA>
 <xmx:ZGE2a7FnE2T6NIhF2xKPglKW2mDeNk40LIOCtAb3XDhSlbvCdf3ZRQ>
 <xmx:ZGE2a4DuEqoZDKgH4Kchq2wmWNPqrYxtEfDDGI84L_KM_aWhGaTwZg>
 <xmx:ZGE2a4wSz6wYnO6VplQWgGgrzH4oUIhcKKc7NXaT4ZM3ivrqdkbUsEhh>
Feedback-ID: i78584a88:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 31 Dec 2026 09:06:26 -0500 (EST)
Message-ID: <7cfb0ea0-70af-4d47-9dc8-0e720902574f@kernel.org>
Date: Thu, 31 Dec 2026 15:06:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/tyr: add missing newlines to log messages
To: Bohdan Tsap <bohdaq@gmail.com>
Cc: deborah.brouwer@collabora.com, daniel.almeida@collabora.com,
 aliceryhl@google.com, airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org,
 boris.brezillon@collabora.com, dri-devel@lists.freedesktop.org,
 rust-for-linux@vger.kernel.org
References: <azV8XFvlW4uI4ULd@um790>
 <20261231021937.1075676-1-bohdaq@gmail.com>
From: Danilo Krummrich <dakr@kernel.org>
Content-Language: en-US
In-Reply-To: <20261231021937.1075676-1-bohdaq@gmail.com>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-8.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/31/26 3:19 AM, Bohdan Tsap wrote:
> If that's worth having for Tyr, I'll send a v2 with the commit message
> fixed. If not, please drop it.

It would be good to keep this consistent, deviating hurts muscle memory and
bothers every project with the question of which scheme to follow.

Thanks,
Danilo
