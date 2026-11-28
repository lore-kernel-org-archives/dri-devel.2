Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41C26606A31C
	for <dri-devel@archiver.kernel.org>; Sat, 28 Nov 2026 14:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pixelcluster.dev header.i=@pixelcluster.dev header.a=rsa-sha256 header.s=ovhmo-selector-1 header.b=wGpSPRkw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96F0410E78B;
	Sat, 28 Nov 2026 14:46:37 +0000 (UTC)
Received: from smtpout3.mo538.mail-out.ovh.net
 (smtpout3.mo538.mail-out.ovh.net [51.210.91.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7282010E034
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 14:46:31 +0000 (UTC)
Received: from director4.derp.mail-out.ovh.net
 (director4.derp.mail-out.ovh.net [79.137.60.37])
 by mo538.mail-out.ovh.net (Postfix) with ESMTPS id 4jcClm6qCfz5w6g;
 Sat, 28 Nov 2026 14:46:28 +0000 (UTC)
Received: from director4.derp.mail-out.ovh.net
 (director4.derp.mail-out.ovh.net. [127.0.0.1])
 by director4.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
 for <arunpravin.paneerselvam@amd.com>; Sat, 28 Nov 2026 14:46:28 +0000 (UTC)
Received: from mta6.priv.ovhmail-u1.ea.mail.ovh.net (unknown [10.110.164.182])
 by director4.derp.mail-out.ovh.net (Postfix) with ESMTPS id
 4jcClm5VR4z1y1g; Sat, 28 Nov 2026 14:46:28 +0000 (UTC)
Received: from pixelcluster.dev (unknown [10.1.6.0])
 (Authenticated sender: nat@pixelcluster.dev)
 by mta6.priv.ovhmail-u1.ea.mail.ovh.net (Postfix) with ESMTPSA id 3DC328E2176; 
 Sat, 28 Nov 2026 14:46:28 +0000 (UTC)
Authentication-Results: garm.ovh; auth=pass
 (GARM-101G004e7a89d11-965c-4507-a102-db2dd8868bb9,
 DD7CBDE95ADB26221FD59AA4B267ECD60F4D38AA) smtp.auth=nat@pixelcluster.dev
X-OVh-ClientIp: 141.95.41.139
From: Natalie Vock <nat@pixelcluster.dev>
To: arunpravin.paneerselvam@amd.com, dri-devel@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, peisong0528@gmail.com
Subject: Re: drm/ttm/tests: KUnit coverage for a busy eviction candidate
Date: Sat, 28 Nov 2026 15:46:27 +0100
Message-ID: <5NP1Q5YvTBa3tSr2YN-MHw@pixelcluster.dev>
In-Reply-To: <CALbj1i7RyG383Ay7gPwXuVC+NN=K9ra-VM3AtO3q8nskZJkcPg@mail.gmail.com>
References: <CALbj1i7RyG383Ay7gPwXuVC+NN=K9ra-VM3AtO3q8nskZJkcPg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
x-ovh-tracer-id: 16808559710910570778
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTGlZt7Ee+rF41uR9XEZjscrzedsWzDQfwej+Vwi6FUcR56HWaX5bVBTVqn7CCGQAKS+3nc6hlS6HghwtSSKbtLhXXe0nNwwVpTqyIA1GegdU7FZbaHVjEiSnynUtSmqBAas9tjKaaAw6mzLicrVaqB5lf97DBKM3v1nv10RcFyBBM4bW8l8AHsOEUL5zuO5/zhyLGm30a4NUnCn0uHRFtQqHXfx/xOtRQUFcLTaj4oED69x2gzZRKd7Z26VIHT0tuKobE+ES3n0M1KzK04ivM9fhj3s5LUPVYWXfEFFMoS1GrR1QBo2S2NzPBbRsLxHJOgZr8dzO3Y9VQ2/mjKRRGSJZcJHHveLi9/J1i3kPH25GKpdturqiK53uiHyKbLWS+XT1oUzQ+dEWEpXoRQ+nge8m6PVSAXSCVf4I5+ynMZ8wLAVW+yekmrSU+ft67pUToWFs2dpFaBGCn9RPJumKMSHMQ9woyLIUZKbwbwPDSnflreAznp15ZqTqSRITCyq/SPo0dCYXIpaj9MDedAlcfzZCoCG/oQYL6/y7ohpXFFfsF9mA3P84kiFbDV1yRjAl01yHib6N13atbpoK29Ghz723deFKquugEHKfamjbapJgVBsLNBN6EP3uLxkkWU0PHZCOybCwy9Io1x6R+9ixf9FDTgVerEocLLEc77N6XX84w
DKIM-Signature: a=rsa-sha256; bh=Mae94nxjXnEN2jKFfVCUlDsO8rpi8kzr1YSc2fLaWZM=; 
 c=relaxed/relaxed; d=pixelcluster.dev; h=From;
 s=ovhmo-selector-1; t=1795877189; v=1;
 b=wGpSPRkw51W7HX/5uSsVfNT4WWiCT7JBbECrMb2bMfOe6e9Wrk7hSvhKYICHQH/TNRBh4pme
 507hadCuguL9Mn1rGIE8OcSuOa+xbPasPBH4rV7IiraNvbemNCI9nrGiI43JK3r9OVzB+IQvgsb
 ECTbFOxvM9EmqvBXWMyHEhepedcNFUKkV/MlQtlAnT5Yag5TND84bWibcfnFuS8vUgI5GapiRs7
 obu5tCdCjdyC5oHqO3I63eQ1Rn1AzfhBSFzHZEATGZx83w9k+zm/PheGirDUKQbvjy41dhEEhRs
 MHBi0ytCYqHt71oUKjHaoOpHysFXcVZsggqjHKYJ7yjmg==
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Monday, 23 November 2026 13:27 peisong0528@gmail.com wrote:
> Hi,
> 
> I'd like to work on the TODO in drivers/gpu/drm/ttm/tests/TODO for a
> KUnit case where the only evictable buffer object is busy. Is anyone
> already working on this case? If not, I'd like to take it on.

Nobody's working on this right now, to my knowledge. Feel free to take
it on if you want. If you have questions or are stuck on something,
don't hesitate to reach out :)

Best,
Natalie



