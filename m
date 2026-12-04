Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 726C9606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 20:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OME+a6Dc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D9E3610E649;
	Fri,  4 Dec 2026 20:44:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D87510E649
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 20:44:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D750844442;
 Fri,  4 Dec 2026 20:44:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A44F1F0093B;
 Fri,  4 Dec 2026 20:44:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796417088;
 bh=HplKe4kYdEOSMqAP1l3sN8mD+QINbw5gOFrsxIn0goA=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=OME+a6DcHqXqGHglMLl8q7D2yK/C4mB8k31GoHQtNAzXq1cft3sHJGo3TKJ/9vTSc
 63ee0T0po/ipMjlylkmyEpa45cjNpjBtChPrgBpsgkTlF0te0HnhNgAkWhxbjGPRZ0
 52aFEuZTNxPtEliIJ4U1W9ZcpF6f2rKrL8ycdXJHWMzfom2ylIWJO9wEG3T/dV/N25
 up+GB1Q1bB4GUW1BhqRwIee7uawDzARXdyXxW//AUls2Tj4YvFZbgnwJ9jgujqfmHa
 +cc/gEMjEy29YtWGYlFfehsXDA1U46ZwHhxi15gLDABAqgRGpMstHRnSjRWaLjjmzx
 v32ClYVtlT/JA==
Date: Fri, 4 Dec 2026 14:44:46 -0600
From: Rob Herring <robh@kernel.org>
To: =?iso-8859-1?Q?Ma=EDra?= Canal <mcanal@igalia.com>
Cc: Iago Toral <itoral@igalia.com>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Melissa Wen <mwen@igalia.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Nicolas Saenz Julienne <nsaenz@kernel.org>, kernel-dev@igalia.com,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: gpu: v3d: Require resets for BCM2711
 and BCM2712
Message-ID: <20261204204446.GA1192239-robh@kernel.org>
References: <20261122-v3d-remove-33-41-v1-0-52152b454ad8@igalia.com>
 <20261122-v3d-remove-33-41-v1-1-52152b454ad8@igalia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261122-v3d-remove-33-41-v1-1-52152b454ad8@igalia.com>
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 22, 2026 at 12:47:23PM -0300, Maíra Canal wrote:
> BCM2711 and BCM2712 reset V3D through the reset controller and have no
> bridge registers to fall back on. Make "resets" required for them.
> 
> BCM7268 and BCM7278 have a register set for bridge resets, so "resets"
> remains optional for them.

What does making resets required have to do with removing these 2 
chips? No need for that to be in this series. Why don't you just remove 
these 2 chips?

Do all the users have 'resets' already? If not, add resets to users, 
wait, and then make it required in the binding.

Rob
