Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3355606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=DdHoMlCf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 147F910E1A4;
	Wed, 16 Dec 2026 06:57:26 +0000 (UTC)
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7AA1410E1A4
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 06:57:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com; 
 s=default;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
 References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=J5xx1sQ/dZAOKHB0p3dEg5LN76TUTGM4n4uqcq2nYRI=; b=DdHoMlCfjuAE2/ieK1MeR8R2AO
 yzxb1sIKPrxpMJcnBsGW3Z7HBLCNU4bqBpHPac7SHHgoRl5sgnHAwbnZ80LetnoPQLGCE2vvZfa20
 wqQpt7fi6l5KLjxONZhiG5YEnQZSwP52Vsx0Sdv5Hjofi8KAv5HcRBAiivuGxdttl4KD+TjTDWsRa
 GZMBCkc2soY4wlydD52S/ZCj4Y5UjHuPF5bk+xL8ruWBl9nRzuUqoNrySpqluMQSdYUFFe9SwAVkB
 cP1n3G9IIEIzjVyrzoHfs8egVOKK9ngzKbZmx3pB2JUkWzJIS8CDF5mSd8w8gIOUiAlJ/jag0Q2AP
 xGul+VRA==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:34452
 helo=[192.168.69.52])
 by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
 (Exim 4.100.3) (envelope-from <andrej.picej@norik.com>)
 id 1xdiwv-00000008cUl-3dum; Wed, 16 Dec 2026 07:57:17 +0100
Message-ID: <d245b1a1-17d3-429c-bcce-0192effd6dd2@norik.com>
Date: Wed, 16 Dec 2026 07:57:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] drm/panel: simple: Use datasheet timings for POWERTIP
 PH128800T006-ZHC01
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org,
 Frank.Li@kernel.org
References: <20261208075341.1718159-1-andrej.picej@norik.com>
 <20261208075341.1718159-2-andrej.picej@norik.com>
 <sashiko-outbox-255968@kernel.org>
Content-Language: en-US
From: Andrej Picej <andrej.picej@norik.com>
In-Reply-To: <sashiko-outbox-255968@kernel.org>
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



On 8. 12. 26 09:14, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> This fixes the out-of-spec timings introduced with the panel entry.
> Should it include:
> 
>    Fixes: fd6aa8f2dcb7 ("drm/panel: simple: Add POWERTIP PH128800T006-ZHC01 panel entry")

I left the Fixes tag out on purpose. A stable backport of this patch
without patch 2 would break the i.MX8MP overlays.

> 
> [Severity: Medium]
> Does changing the typical pixel clock from 66.5 MHz to 72.4 MHz break LVDS
> output on i.MX8MP boards with existing DTBs?
> 

Yes, for the three i.MX8MP overlays with this panel, which is why patch
2 updates them. See my reply on patch 2 for the merge order.

Best regards,
Andrej
