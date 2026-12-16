Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A312606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=VcBag2jC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9ECCB10E7BA;
	Wed, 16 Dec 2026 07:12:06 +0000 (UTC)
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C243C10E825
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:12:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com; 
 s=default;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Cc
 :To:From:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gqMybFqfC3VZKbTxIF1D+b8iN3cGErlgk6a8AObSP0M=; b=VcBag2jCic7+JYmSPLguz0HQ3B
 hUBEGLiJdsFY5q0T6Jt8pqbTKFmxzPmcLuzoRZR/RBq0Nan6NjgLWSZBskugvBHhyHSII3M6qIAC/
 aygbNejJd0JySRpwPSTKmhXXmfduHeZGXfOtkCmJUjEfIzDJ5nNa2cxdsuy63yGSmSvkHCLId2Zr4
 vDs2aGMy1iSHVebAW2743jIbrXhu+mDBvfURytrwzHfpiHmKApfMJBFjcsohiBn7LzjQtezpoR+HD
 ePIHFlq4oGpeZo1H31SWKDGc/fT94X5mRLQWfCb7OZsw9rK7PJW28oRxikMm2DpTV9YGAbnRUjKPh
 2OQw9hAA==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:44454
 helo=[192.168.69.52])
 by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
 (Exim 4.100.3) (envelope-from <andrej.picej@norik.com>)
 id 1xdjB9-00000008dPK-02tf; Wed, 16 Dec 2026 08:11:59 +0100
Message-ID: <6df4e756-65e6-42c9-b59a-8c88afee233e@norik.com>
Date: Wed, 16 Dec 2026 08:11:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] arm64: dts: imx8mp: phytec: Set VIDEO_PLL1 for
 PH128800T006 panel
From: Andrej Picej <andrej.picej@norik.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org,
 Frank.Li@kernel.org, neil.armstrong@linaro.org
References: <20261208075341.1718159-1-andrej.picej@norik.com>
 <20261208075341.1718159-3-andrej.picej@norik.com>
 <sashiko-outbox-255965@kernel.org>
 <370b53ef-30ec-41fd-a801-5c25533c5a16@norik.com>
Content-Language: en-US
In-Reply-To: <370b53ef-30ec-41fd-a801-5c25533c5a16@norik.com>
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

Adding Neil to Cc, the Sashiko review went only to a subset of the
original recipients.

On 16. 12. 26 07:53, Andrej Picej wrote:
> 
> On 8. 12. 26 09:08, sashiko-bot@kernel.org wrote:
>>
>> [Severity: High]
>> Does changing the assigned IMX8MP_VIDEO_PLL1 rate to 506.8 MHz create a
>> bidirectional DT/kernel ABI break across all three overlays?
>>
> 
> Yes, patches 1 and 2 depend on each other on i.MX8MP. With only one of
> them applied, VIDEO_PLL1 is no longer 7 times the pixel clock and the
> LVDS output breaks. With patch 1 alone I get a garbled image on the
> phyBOARD-Pollux.
> 
> The affected DTBs are the three PHYTEC overlays for this panel, which
> are built and shipped together with the kernel, so in practice this is
> a question of merge order: patches 1 and 2 should land in the same
> release. Patch 3 also needs patch 1.
> 
> Neil, Frank: one tree with an Ack, or both trees in the same cycle?
> Whatever you prefer.
> 
> Best regards,
> Andrej
