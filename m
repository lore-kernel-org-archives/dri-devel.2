Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 162CA606A331
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:52:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=juj12P+I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79DB010F761;
	Mon, 14 Dec 2026 15:52:34 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D6A3810F761
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:52:27 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797263546; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:ShLQFCAGH5IG+xedjGcMzpsPEAJH
 2jdCewKFnwyUuZxsssjrxbwAnwxYNDS5Gl5gXXSdtwhqZXhDa+GF7Zd0ivRLlycqixm+k4jSCPn
 4y155lBGFbAFrZkf2vv1xQ/LjjStSI0zk9qtQsKGIFrSsbjo+bXb3A4Va0uwjDFFMObWsXVmEyq
 FIQGlrxeoN2UVMRZxqIH3bwRePZVxBZ99RRDaLNH41AKPenImVsYpQkrt0azQg4GJ7EFcBeRrKS
 h3hypEAnI8mW8yikfmMBlAAwGglYhuOKjzBXg+syWKeVcLjFDM3ZMdvOi5/e3z4LkZY/PBlVH21
 oKRXxI/y6BB6oA==;
Message-Instance: m=1; h=sha256: V0m7nSnqwFVElB6+dtNvSHHp+ABRmf+0HeNuVFAxgCg=:
 6JbhAP/5ZIpADsaZ6onz00aaGaiL4kdGiw7Tn+0LBys=, sha512:
 uKOva23hch++HfqPzlSbKesqhIz6vNMKbHA1mSQLEuZddkLgxkOvkxn3si5FZj+NKtH7A+WFLSjTlHzKMItABw==:
 2JNgINnHrfAbb8ubgGjlbv1cjLeXkW76r9Dxjobc7WkWbNim2lpU3Rw7DcsLhuf34/wGusX2VPBQveWfbQHP4A==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797263546; x=1797868346; i=deller@gmx.de;
 bh=2z68tP7lnRzO6bEs10N2LPC3ryhW9fEh7tPh7uCSLq0=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=juj12P+I6shY72w0bBKHxubJS6D3W2BqfFS4OR4V8N8IRnldrccLJVcO55lnxYba
 /CUDJYHcG7HUC0Eh6glosUnE/OG1X0UOk5LrB6TtRVkibVCnB9Mb98+6oxeBByOyo
 plw36IutwwwEk4z6rxMQfJ/ybVP+psQB6ohyJzHbZoGDtj42AWpN8Inq6NqYuXhEC
 hLdpLi1oEc0YahCG/EIKMGlIrnJeDSpd6HjmzX8vb+rHV8kFLV4Dem0WQWkdMxj1S
 MNLYftZ1xrWkz7x+BYpsShG5pZhQ/V2irWkmEKXemCTK45DMuZVg2HDx7ZOrrGmB1
 nycHw0xJczAiWfSlfQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MoO6M-1yAIID3Mxk-00omq4; Mon, 14
 Dec 2026 16:52:26 +0100
Message-ID: <9d61060d-6ef9-40de-aa82-28f8a5b9e8fa@gmx.de>
Date: Mon, 14 Dec 2026 16:52:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fbdev: matrox: Keep mappings alive until deferred removal
 completes
To: Shuo Qin <23159100078@stu.xidian.edu.cn>
Cc: Shixiong Ou <oushixiong@kylinos.cn>, linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Bin Yu <byu@xidian.edu.cn>, Cheng Wen <wencheng@xidian.edu.cn>,
 XinCheng Wang <26031212453@stu.xidian.edu.cn>
References: <20261214070122.51492-5-23159100078@stu.xidian.edu.cn>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261214070122.51492-5-23159100078@stu.xidian.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:3f5e7ez3j6Lp//AFuJp0IMT5dViKUP7Od7rI7Ib+NRgu7Qy1fDt
 22CbRzobfO3aBC+xlDtBM2Q8WvcVaYHWw/XbwjgQecCKDVcGVet9ZpuD1B/S+pTTbZfB14a
 S8XKar56AinNqAyPdGxU5juIjvKnR8HQ0SRox1eyxcxcyYx7ebbwBjHLOFs3h8xRO0AfoBx
 JnDaJL3SQAVLl85I+4VDw==
UI-OutboundReport: notjunk:1;M01:P0:8t6vrbT1sMg=;vzo04Zi3yt9zoptt+P3ZlagVwHa
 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
 lps=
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 08:01, Shuo Qin wrote:
> matroxfb_remove() marks the device dead and returns while the
> framebuffer is in use. The last close finishes removal. With managed
> resources, the driver core unmaps the registers and video memory as
> soon as the PCI remove callback returns. The console can still access
> the framebuffer in the meantime.
>=20
> Restore explicit mapping and region management so that the existing
> deferred cleanup releases them. Hold a PCI device reference across
> deferred removal and balance pci_enable_device() on probe failure
> and final cleanup.
>=20
> Fixes: b2c3a91e2ba88 ("fbdev: matrox: Convert to managed PCI and ioremap=
 API")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/r/20260813130207.C1F8E1F000E9@smtp.kernel.=
org
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
> ---
>   drivers/video/fbdev/matrox/matroxfb_base.c | 40 +++++++++++++++-------
>   1 file changed, 27 insertions(+), 13 deletions(-)Thanks for your patch=
!

But, can you make this two patches and resend?
The first patch should be a "git revert b2c3a91e2ba88" and a reasoning why=
 it needs
to be reverted, and then a second patch which fixes the rest?

Helge
