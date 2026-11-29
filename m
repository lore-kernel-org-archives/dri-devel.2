Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95048606A323
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 13:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=emersion.fr header.i=@emersion.fr header.a=rsa-sha256 header.s=protonmail2 header.b=An9bLXyV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C6A5B10E34A;
	Sun, 29 Nov 2026 13:05:07 +0000 (UTC)
Received: from mail-244102.protonmail.ch (mail-244102.protonmail.ch
 [109.224.244.102])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E254310E34A
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 13:05:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=emersion.fr;
 s=protonmail2; t=1795957479; x=1796216679;
 bh=dVPyT5pwQZG3YuoHSzqTWhhJmfyokpyOBmwrp1NCyWo=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=An9bLXyVDTbKT9ih1xAgv6ZliazRykY2x+n7vg3K2qRVGvcsNtmS4IlBAhjDP46uT
 D66zRSOGMuFUmG/3uzAPjZA9a+Lrwexx/dC6CrIdMb3KdWiMz2OqzU6+4jBm532l9e
 wjqb2qW4DlXfYuHBn23XtkMG64E3thDxUCB4CSKjCSa//TxEKhSkpIPyzG7M2/K0A5
 5t6yvQvpTOG9tsa9qVDH70j6WEFRl8SmId1sWEDtd1ypkn+gqTi59ulfzCy62HOK8T
 3q5cDl4UuDc3cIIUZwiGQcT9yKjPJ0AKKvML34jjmggnpQvdTvoIGU0AEfGfK+E9g6
 1F8M+lzcdL98w==
Date: Sun, 29 Nov 2026 13:04:35 +0000
To: dri-devel@lists.freedesktop.org
From: Simon Ser <contact@emersion.fr>
Cc: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Matt Roper <matthew.d.roper@intel.com>,
 =?utf-8?Q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>,
 Daniel Stone <daniels@collabora.com>
Subject: Re: [PATCH] drm: guard Linux-specific headers behind check in
 drm_mode.h
Message-ID: <HFBJLf5DGqSeBxzXrxLUxI0X98ermw5RoAyQ3-vn9ynPPUCVsUaBkH7vs3W0axym2311yoeJkCJ4W671tB_k0W58cb8ZCfJcThO4gjiQI-c=@emersion.fr>
In-Reply-To: <20261025113946.111649-1-contact@emersion.fr>
References: <20261025113946.111649-1-contact@emersion.fr>
Feedback-ID: 1358184:user:proton
X-Pm-Message-ID: a30025e83aea0f307f7c360250f1bf2298322bdb
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, could anyone review this patch? It's blocking libdrm header upgrades.
