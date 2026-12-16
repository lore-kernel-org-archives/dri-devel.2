Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4606F606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=A9XYMRtH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B30C3112245;
	Wed, 16 Dec 2026 06:58:39 +0000 (UTC)
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41D33112245
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 06:58:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com; 
 s=default;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
 References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+Qfg+v9zcm2vpbeZDkFrJ+zaaIRW1lhOiQX986nxU9g=; b=A9XYMRtHyWsUs8fcZkW/Rq47kL
 dzT423D7T3Mv0lhUkrMQQoeU5heBYe1EBERNSDL1JxXsmbeSzCUFRR/uLUq7OCB8j7VBRy/cOMtaB
 F4ukmLdjLr1Gf6uExm/cGpSmyyKBS4YXRdoUqqsQJdDSET9bPxEqsJoxyYxMwZCA/r2kIMxFK7mAU
 CyUhJCy0fRDtztWXJAes9Oq1CLMV/uko44rKxPt8zAkzYTGI1uJmgQMZTCZqwRWY3ObO/7bTV148T
 bQBTSJMjd8+eBLpni8JNSmHIkixaTrF71v/9JgMCbF8Es5f8phxofhn8LjfZIW7DN8vrGy9jQWbMn
 23LZrBDw==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:58774
 helo=[192.168.69.52])
 by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
 (Exim 4.100.3) (envelope-from <andrej.picej@norik.com>)
 id 1xdiy8-00000008cY5-3HtF; Wed, 16 Dec 2026 07:58:32 +0100
Message-ID: <6cf156e0-3c48-43de-b9d7-2fd0de0811da@norik.com>
Date: Wed, 16 Dec 2026 07:58:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] arm64: dts:
 imx8mm-phyboard-polis-peb-av-10-ph128800t006: Fix display glitches
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org,
 Frank.Li@kernel.org
References: <20261208075341.1718159-1-andrej.picej@norik.com>
 <20261208075341.1718159-4-andrej.picej@norik.com>
 <sashiko-outbox-255962@kernel.org>
Content-Language: en-US
From: Andrej Picej <andrej.picej@norik.com>
In-Reply-To: <sashiko-outbox-255962@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse,
 please include it with any abuse report
X-AntiAbuse: Primary Hostname - cp2.siel.si
X-AntiAbuse: Original Domain - lists.freedesktop.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - norik.com
X-Get-Message-Sender-Via: cp2.siel.si: authenticated_id: andrej.picej@norik.com
X-Authenticated-Sender: cp2.siel.si: andrej.picej@norik.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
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
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 8. 12. 26 09:02, sashiko-bot@kernel.org wrote:
> 
> [Severity: Low]
> This fixes display glitches on the PH128800T006-ZHC01 overlay, so stable
> backport tooling will not track it without a Fixes tag.  Should this
> include:
> 
>    Fixes: f7a77fb14c7f ("arm64: dts: imx8mm-phyboard-polis-peb-av-10-ph128800t006")
> 

No. This patch needs patch 1: as long as the panel has a fixed mode,
panel-simple rejects the panel-timing node. Patch 1 has no Fixes tag
(see my reply there), so a Fixes tag here would only get this patch
backported without the change it depends on.

Best regards,
Andrej
