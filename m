Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0934606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 20:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=UjyPMCn/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1EBB910E0BA;
	Fri, 11 Dec 2026 20:59:37 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 67DA810E0BA
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 20:59:30 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797022768; mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:Zz0h0ddsQiBbd6xmrwGL4lHCB6O1
 ZwU3eQ5R83fZ1/iZNzbmEV48x9bm0aMRvOnIU8s6mHWbe5OR+qWhCxKLhtRZdhP1ERWVwTRW8IX
 YjAFH+v9Sw99SLb3L95QhS0HOfpgwNFCV3kpXPakwb42AVaGq43le1GfTA7eRcBHZAAKuGQPsYV
 fJKnEEH4RzRf5UC6r/vhjraWBvj1dwadQfGw75Zz+58aUjbQ8uf7LDJYD74AisYCSIr5XnGNAgO
 90xaCgxwRF2qpxvb3mZPz5B9eGpbsgJrPIFN1BBToWIorr6Zmi4J5OoUj0Zgb4RbT6Q7FCPRg+J
 1ts9ObbqHiAXTw==;
Message-Instance: m=1; h=sha256: 7K0kLC3/jx8vV50+evEQBlpDixKiwOECtA9P7RUBlw8=:
 OVuPigIndaO7I6yL7pCbX4zf5bvf0pIXrHmxRqSy+J8=, sha512:
 zFQ3jUdYgx+7MmIvDECWDaYWl9rmJm7G9FR6WTskkvXeyIQGilUSLspw6y3KkBs06ZNi11AJVPBFLiAc+XjaqA==:
 FFXvwejrnpIVs08/AOrM5kZgAjG4XtRXWrdar8ulf6zIKDj1C1G8wormHKgSagKDFHDCjVLFIZyAWYeP6WsT1g==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797022764; x=1797627564; i=w_armin@gmx.de;
 bh=eX2rH2PLaQN/M01lj86wKVDwSTdKpZlK/VBlDblx8iI=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=UjyPMCn/JQt6RS7PENlZ7labq7mTpZGjeQ5yb6r6W502Jcg3YT6kT+/mbtF/Nj/N
 Gzga0uUbHpmzrJyULvc+/a680FE5wgQKbWVutN6SLZAa2w6TEK4SkeaXOAKo/uVSW
 qK8X0fFi2mze8Liq+vG0W0SmUt123r1hyyrGzN+mOlleOuGbV/yIo6FOQgGeHJta+
 leLz7c4BVIKMAItXaynkkRE0FprKX51NbPtFzgQ+ZGrupV6M9w1CxmJCPodq1Ktnz
 6ko/aQiiuN0edYO4pYOWy5ouusBVrPopB5JYjAvHOXGP3yLmM7ATL21Gl2NLVYE0v
 28B8TvLLNyK4ae82/A==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1M6DWs-1xVY8Z3lxg-006c4G; Fri, 11
 Dec 2026 21:59:24 +0100
Message-ID: <b595da74-4608-4d88-b177-233806062fdb@gmx.de>
Date: Fri, 11 Dec 2026 21:59:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/nouveau: Fix Kconfig issue with CONFIG_ACPI_WMI
To: Danilo Krummrich <dakr@kernel.org>
Cc: lyude@redhat.com, maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 airlied@gmail.com, simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261107001330.403365-1-W_Armin@gmx.de>
 <20261205215954.23582-1-dakr@kernel.org>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <20261205215954.23582-1-dakr@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:dO73xOLrrzbEl8b1m3lLRKztta3xpLn1rfjzl8Pv64oxGqmMT9N
 KB4qclsBz6KIiDKCslUUwtYnu5LtXqyDQlt+RDPJTmhg8uXe8D8puOcBNEns85fYWxtMfdp
 TbCG2RchBOTTYH+s2M3UAZLMuS4C0oOaZsbnT/QNwgTNoHJnvj2rcofWa2fcBbkRFlTROzv
 4UZuuLiJrdPVD044BGMwA==
UI-OutboundReport: notjunk:1;M01:P0:PAJHwNlDTD4=;coaoFHmuo2A1qYkyA4mpVHKyu2K
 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
 93i3tFI+8OdRjpCFBlGIY9q/LtNNkS6HY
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 05.12.26 um 22:59 schrieb Danilo Krummrich:

> On Sat,  7 Nov 2026 01:13:05 +0100, Armin Wolf wrote:
>> [PATCH] drm/nouveau: Fix Kconfig issue with CONFIG_ACPI_WMI
> Applied, thanks!
>
>    Branch: drm-misc-fixes
>    Tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git
>
> [1/1] drm/nouveau: Fix Kconfig issue with CONFIG_ACPI_WMI
>        commit: f3c74d724c1f
>
> The patch will appear in the next linux-next integration (typically within 24
> hours on weekdays).
>
> The patch is queued up for Linus's tree and should land in the next -rc release.

Thank you :)

