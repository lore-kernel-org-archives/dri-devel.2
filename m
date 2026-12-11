Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41BA8606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJnNl3Wj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C6E410FB17;
	Fri, 11 Dec 2026 19:59:03 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0871E10FB17
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 19:58:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1C610600C0;
 Fri, 11 Dec 2026 19:58:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F1421F01562;
 Fri, 11 Dec 2026 19:58:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797019135;
 bh=lnuyGPKwmo1JZA+TlVJjziwvRJR3dTeYY4LfMhM6Iac=;
 h=From:To:Cc:In-Reply-To:References:Subject:Date;
 b=CJnNl3WjXC+epAArW+xuU9w6EDJNUHVXKIHvOjpCwzqmufv4aKXdGoeUokzQ0PK+w
 4ihqQz4ypG8hBKRtX3oJK9slY1OoMQ8ClMO+84x4A+Qh9n6d1BAz4wNz0eMoPkjY4n
 NVUDejpb1vJNxg0K+WSMv+rDa1J6knO8+RFCbMOq0oELGStYQ9fwNxrYfsovxkZP96
 8WaVJilxI3TABMNAsgtPMw5F2GJx4VK0c/V/fBxyG2VcYSZ2ZrHVEdMAT+ycOwX2hp
 dJQ0QBtfHP/7kiHmNK2jKOcEkyE+ogIWxeRkEjOLLBvc1H3De1EEMc39kYrJC1gLX2
 X906A5szP+PQw==
From: Daniel Almeida <daniel.almeida@kernel.org>
To: dakr@kernel.org, simona@ffwll.ch, airlied@gmail.com, 
 aliceryhl@google.com, Daniel Almeida <daniel.almeida@collabora.com>
Cc: Sami Tolvanen <samitolvanen@google.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org
In-Reply-To: <20261127-tyr-fw-parser-v1-0-8aab2a711f9b@collabora.com>
References: <20261127-tyr-fw-parser-v1-0-8aab2a711f9b@collabora.com>
Subject: Re: [PATCH RESEND 0/3] drm/tyr: KUnit tests and fixes for the
 firmware parser
Message-Id: <179701911548.740899.14688264073177926888.b4-ty@b4>
Date: Fri, 11 Dec 2026 16:58:35 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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

On Fri, 27 Nov 2026 15:01:36 -0300, Daniel Almeida wrote:
> drm/tyr: KUnit tests and fixes for the firmware parser
> 
> Tyr's firmware parser has no tests at all. Assuming well-formed files in
> linux-firmware, it means that the error paths in the parser are not
> tested. This is a bad combination for code that directly consumes
> userspace data.
> 
> [...]

Applied to drm-rust-next, thanks!

I added Sami's Co-developed-by and Signed-off-by to patches 2 and 3, as
agreed on the list.

[1/3] drm/tyr: add KUnit tests for the firmware parser
      commit: 17864eacc8706a4566b2daec23304cc97f7fb48c
[2/3] drm/tyr: reject firmware sections that overlap
      commit: 36a64ae1bcc756bda6045722057814bc97eebf9a
[3/3] drm/tyr: reject firmware sections with oversized data
      commit: dafa9218c3bfdef1d86111e4d2c298cb37a1aea3

