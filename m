Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4DB606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=tEBHa9w7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A7D6211245B;
	Wed,  9 Dec 2026 16:22:01 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 78E9411246C
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:21:54 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796833313; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:ZxIZYWohIST2yyK460kiNKa4DWUO
 hAFtRiaKSBqoeCRQ88JVBvVEfZWMdfOzAFzfuAU8sEYQ9ZpSPJ/YRLDB5UN3rw+PIPCERaKKQOR
 llhZ6P/SRCfW2jun2NpWKA9RyJondxQ2h4CngNacviZkBt5lLOfQgcCOTsWZJlE+6jWmoy7TuaJ
 P0eLsE5ivujww9iuUWviFMETMf8yiiDDm/pBtujZ7ijX7bB1f/bSwsAiF/rlpqWUnDimFobxwJ+
 lxUV6QrfFz2okSUwLF1y4wYAyucHVQYB2ijdue1jKSakroChWZZHQBjDz+1GBnSBVQPAn1Ms9o6
 6goSN+u+bAT4Xg==;
Message-Instance: m=1; h=sha256: UdK53UgJ5uhbSSb87v1ju6gPBzfUUURF7iZxUVm8xo8=:
 6JKbJJ7CMIYJDaMLsR1PktP9Y7anv8ugqn07uKklxLY=, sha512:
 nAXEW5/+fR/pNx4xtHDgPD6a6sU2/EZed4lirHAJbUTJCC9xtKQ4CiGAhykCkNUQlt0zTPVXjhEf+T/rcB6/eA==:
 1OaHprWiHn5vSCtRJcWRHZwp0GSzyIzAOFxo8ob+hYlXcdVX4yQSFWjBqGBkkTmatjSCH9J3AaFBP0pa2IOajw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1796833302; x=1797438102; i=deller@gmx.de;
 bh=nS7hNd91CCouCuxDzeToT2HXAd+BhfAVocNlepuBkhE=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=tEBHa9w7UYuupvmbuF16s3HN7WED8jsmX7yC8n39wMf4+p5+y2O/6jItTvMENgZG
 zJRfKP+qNY96wf6FVn3u7LvJQ8hEhbz9fjAgRtjLG3LcpAMxrKWc8Z3RFWo2ZnrUi
 5bctnhIMsVqy/gouFVHpNH6MGRi8bIFUMpwTtpW32jdBkiN8TCjDuLcSiph7vq4Wd
 GTCfprnBqmyPz17ecQLotXxfKIw9nG9mv1K2S9IpLuzRMSYfWVQIwAIy3Y1r+ZKLA
 xdIjLOAfPGf0A30IHvJthvNpCLD9AzKelPYbTx0Z9N13dny47z9cZMAtX1JaBkOKV
 MvyON0ifXimxyefsBA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MOzT4-1xnWiP44A0-00VBiP; Wed, 09
 Dec 2026 17:21:42 +0100
Message-ID: <a0890f49-ceaa-4400-aaa8-2fae952227ce@gmx.de>
Date: Wed, 9 Dec 2026 17:21:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fbdev: kyro: Release framebuffer state from the destroy
 callback
To: Shuo Qin <23159100078@stu.xidian.edu.cn>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>,
 Cheng Wen <wencheng@xidian.edu.cn>,
 XinCheng Wang <26031212453@stu.xidian.edu.cn>
References: <20261205095510.114307-1-23159100078@stu.xidian.edu.cn>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261205095510.114307-1-23159100078@stu.xidian.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:GTiI+htCVXLpoxt9zYSHTPBhKfcs6ZKJfG+Z9VHcRZR/OJj43uT
 53OewGOdaEkp/RWmViYt5DvbIfNmoA/cyOO0J76vqeHQ+qsdKIh6qeaOidVQRSJ89/9J1/3
 uwWIhCF1+CJm222UU6YCBqou82ldhWZJR0m6tDDMhk1Bb0Ec4nPXvl2V5OdmfJlFTu+1mDs
 B13VPE43apripAvCjuA0w==
UI-OutboundReport: notjunk:1;M01:P0:jXbDCZvYgjU=;fU47hcGx1+9l4iANXMHlCnqyhlH
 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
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

On 12/5/26 10:55, Shuo Qin wrote:
> An open framebuffer file keeps a reference to fb_info after the device
> is unregistered. kyrofb_remove() nevertheless calls framebuffer_release(=
)
> immediately after unregister_framebuffer(). When a file is still open,
> framebuffer_release() warns and returns without freeing the allocation.
> The final put_fb_info() cannot free it either because fb_destroy is unse=
t.
>=20
> Set fb_destroy to framebuffer_release() and let the framebuffer core
> release the allocation after the final reference is dropped. Keep direct
> release in the probe error paths, before the framebuffer is registered.
>=20
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
> ---
>   drivers/video/fbdev/kyro/fbdev.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
applied.
Thanks!
Helge
