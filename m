Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B619C606A321
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mi4b/vc2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2760E10F444;
	Mon,  7 Dec 2026 16:03:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92AEB10EA5E
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 16:03:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0AE1960DF2;
 Mon,  7 Dec 2026 16:03:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B71D1F00936;
 Mon,  7 Dec 2026 16:03:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796659383;
 bh=Va9K27/8Q51vIkERDcQGgAFFQTA0theQir0E6UyMi3A=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=Mi4b/vc2I07x00KcVbQoZQ9Vb0BtfJiGuZW/bn3coB04lr7dukKb4++9JEFM1fF8s
 Wv28m4puNJ4iVxKzcdPpiWWIABQ/fC4hfkMUCQ0nYQNrpvqI0ioWg0IbH5ob9JtW+K
 R0QWgIqjBMKTcDTKXO+fGlnB+CQtxGJDtn7V56RrhlIKpGvagQWL5R454/Qg7y2ZFE
 zns4/iEOIn9gxAFdiA1vSqoNwvbEaHxlQqVvOmyNOQuQ5tb79OMTQdBVvQ4WPy6KfA
 Q4naDA+aQ9LzOK/q+cJqi0kUi60ru36wuCW2e0qa712ASl8NVJDJ1lsFbY6hxRJKlx
 o89xZ6daxDLuw==
Date: Mon, 7 Dec 2026 10:03:02 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Abdur Rofik <rofikcoga@gmail.com>
Cc: linux-input@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 phone-devel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 2/6] dt-bindings: display: panel: add LG SW43103
Message-ID: <179665938152.547981.4020113845402942821.robh@kernel.org>
References: <20261125032802.8460-1-rofikcoga@gmail.com>
 <20261125032802.8460-3-rofikcoga@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125032802.8460-3-rofikcoga@gmail.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 25 Nov 2026 04:27:58 +0100, Abdur Rofik wrote:
> Document the SW43103 FHD+ AMOLED panel used by the LG V60. The panel
> uses DSI command mode with DSC and DCS backlight control.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---
>  .../bindings/display/panel/lg,sw43103.yaml    | 67 +++++++++++++++++++
>  MAINTAINERS                                   |  5 ++
>  2 files changed, 72 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

