Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F93E606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XwFKSCkL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD95810E219;
	Fri, 11 Dec 2026 18:56:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9716E10EA3B
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 18:56:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A63B661755;
 Fri, 11 Dec 2026 18:56:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B8951F01579;
 Fri, 11 Dec 2026 18:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797015412;
 bh=SY4i6s01+avk3KAf3rc0S5aSMJ3aW1JWXbB2Oi8Ptpg=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=XwFKSCkL/b+SqGi5Aj6y0OLkizERJ2ucucU/EARIIJHH8PY9Ulp01VYQ40jP+ubPf
 NTtUpEDggaKlOqMBUpiPTH+43VOhr1TJtgAZ7rD+UWQI/AH1cqvh042Lx56tlpvlUJ
 TZFXmIsuQcwFRS71zs1PvT21s0Kw5A8pOoJVr9WE4pAvh9dwhipEMpiePS+lyJoFSG
 2mi1RCA8bF/Cq0lOOgCVnhMbyXvUgkL5ohfThXKALLdjtwJf+QLnPJb9CCKb6BUOCW
 NKHAUEz0cu5p2gAUBOxDDh8XF48CtGNITxZUUvqmoSjwr/a9/zJQUAjK8s/wduK1AR
 zRaXu/6R+HFHQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>, Helge Deller <deller@gmx.de>,
 Melbin K Mathew <mlbnkm1@gmail.com>, linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org,
 Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
 Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.12.y 0/3] fbdev mode sysfs fixes for 6.12.y
Date: Fri, 11 Dec 2026 13:56:23 -0500
Message-ID: <2026-12-11-1-daily-reply-0009@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211-fbdev-612-v1-0-b2142570a17f@certik.com>
References: <20261211-fbdev-612-v1-0-b2142570a17f@certik.com>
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Three fbdev fixes for CVE-2026-80580 and CVE-2026-80579, in upstream
> order.

Queued the series for 6.12, thanks.

-- 
Thanks,
Sasha
