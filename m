Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D88606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 10:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hhr2eqYs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 538EF10E43E;
	Thu, 24 Dec 2026 10:36:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E640F10E43E
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 10:36:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E1451600DC;
 Thu, 24 Dec 2026 10:36:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF9461F000D9;
 Thu, 24 Dec 2026 10:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798108602;
 bh=8tTBPGdvhpHDWJTsSTy+xDQBzYnkW1j/byAQ6gVcgrs=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=Hhr2eqYssBRiz5F7TfqaQju9Jwqx6V2DNTf4m+2gbDKrVmEXIrvn08pHCkPhgJXJA
 hL1nNOREIuIJkPCIYJ3QA3WfP5ZkBdI+h/FoIbB8DMb7d3WUy6VyUiTeDc8VRL74zO
 aEWm5H11HDS/w1qy3VuDOUem48VZNQJR39wV6Yw9QFDF2lxKrZLLB5MJplcUZoJeuw
 MUBTP6Bo7EdmSa5u/1yZhMXcIhRhXHZ50eo7Zy8qyRqaPnLFph8cRYRDotT0P5LFaK
 WQjllvujd5RqGmbWZXCKuC+IVh1UOfcE3N8/S/V6H0JuIuqej2jmjdLxj9zi8cQimx
 CZh6Mt2JADKgQ==
Date: Thu, 24 Dec 2026 11:36:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Zhentao Lin <173039613@qq.com>
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, linusw@kernel.org, 
 brgl@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, 
 simona@ffwll.ch, dmitry.baryshkov@oss.qualcomm.com, 895761900@qq.com, 
 dave.stevenson@raspberrypi.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, 
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: Add freenove vendor prefix
Message-ID: <20261224-lush-reasonable-zebu-bf0add@quoll>
References: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
 <tencent_E4488F0C7DAA37600CCF721D4B97E7B37607@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <tencent_E4488F0C7DAA37600CCF721D4B97E7B37607@qq.com>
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 10:31:00AM +0800, Zhentao Lin wrote:
> From: SuhaylZhao <895761900@qq.com>
> 
> Add the Freenove vendor prefix used by the FNK0118C DSI panel bindings.

Google finds Freenove, but no such product, so maybe different
companies?

Best regards,
Krzysztof

