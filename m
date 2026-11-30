Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95FBB606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 10:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pixelcluster.dev header.i=@pixelcluster.dev header.a=rsa-sha256 header.s=ovhmo-selector-1 header.b=jsTNuxt0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E9F8410E209;
	Mon, 30 Nov 2026 10:53:13 +0000 (UTC)
Received: from smtpout6.mo537.mail-out.ovh.net
 (smtpout6.mo537.mail-out.ovh.net [51.210.91.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 819C510E209
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 10:53:08 +0000 (UTC)
Received: from director6.derp.mail-out.ovh.net
 (director6.derp.mail-out.ovh.net [79.137.60.226])
 by mo537.mail-out.ovh.net (Postfix) with ESMTPS id 4jdLTY3t6qz486t;
 Mon, 30 Nov 2026 10:53:05 +0000 (UTC)
Received: from director6.derp.mail-out.ovh.net
 (director6.derp.mail-out.ovh.net. [127.0.0.1])
 by director6.derp.mail-out.ovh.net (inspect_sender_mail_agent) with SMTP
 for <arunpravin.paneerselvam@amd.com>; Mon, 30 Nov 2026 10:53:05 +0000 (UTC)
Received: from mta7.priv.ovhmail-u1.ea.mail.ovh.net (unknown [10.110.43.77])
 by director6.derp.mail-out.ovh.net (Postfix) with ESMTPS id 4jdLTY25y8z460d;
 Mon, 30 Nov 2026 10:53:05 +0000 (UTC)
Received: from pixelcluster.dev (unknown [10.1.6.3])
 (Authenticated sender: nat@pixelcluster.dev)
 by mta7.priv.ovhmail-u1.ea.mail.ovh.net (Postfix) with ESMTPSA id E8F77B8219F; 
 Mon, 30 Nov 2026 10:53:03 +0000 (UTC)
Authentication-Results: garm.ovh; auth=pass
 (GARM-101G004e166c495-85cd-48ad-82eb-ad791070cfa7,
 18A2D3C091FD752DDFF5C486FB1FF7B914670B35) smtp.auth=nat@pixelcluster.dev
X-OVh-ClientIp: 141.95.41.139
From: Natalie Vock <nat@pixelcluster.dev>
To: Arun Pravin <arunpravin.paneerselvam@amd.com>,
 =?UTF-8?B?5a6L5rKb5rO9?= <peisong0528@gmail.com>
Cc: Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Thomas =?UTF-8?B?SGVsbHN0csO2bQ==?= <thomas.hellstrom@linux.intel.com>,
 dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/ttm/tests: Test eviction with the only candidate
 reserved
Date: Mon, 30 Nov 2026 11:53:02 +0100
Message-ID: <aZlI7JdZQUCyX3YBBh1xyg@pixelcluster.dev>
In-Reply-To: <CALbj1i4SvbFbkW9tEnpxg7cVMaq=hJnpDAobiyjdfYhYdLgz7w@mail.gmail.com>
References: <CALbj1i4SvbFbkW9tEnpxg7cVMaq=hJnpDAobiyjdfYhYdLgz7w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
x-ovh-tracer-id: 6165709367492632858
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGalx1Zy4qGTh6GCDx3rlnh+EaI9jNedT+WuPkzBYfy4dLnaaNqJpGDakCka4s96Y25gB7Ns0vLU5bmHAvjQjG8rBxkaaR5uV3vM/reSSSON9Tvv4j6D0tsy5Kaf4k/dPeSCz61n/OSf1cNRubPil4McXGuYGYnj6qow3LHD7FznEnpL1PT5L860uhBzLH1kqwUpntKspxsN6mK+J78Vk/+iEGNTvSs5q8dxqRwj+E8WddeuN+fZ4siK8kOGZsENDuU8KHJl2EPNmw+K+FCmhAzklVZBMBGKsx7Ud06uAJeFiMka+MiXsZaMsWHSCATrkCreEFFYjXWBsAf5W1kOdHJEnZaYaMaBeK+CUWh5weBQ9MvaBWcXIOf9+pFYIUy7MnEq0ihuaS5Ya9JAAqhgU4uRhLcdSJs3xVweMs4k/LUWavxRJBNmWkfeyoz7OHiKOodu2bFTqBg4bNXxjtGx/tjQnQfJwE9I0HpotO2WpRAWR6LAwjYD3DckqmYd81x4ctfq1k1JPFlxBzgRuiiLQUgbtxDsYnhf7XRuPyvYE7yumDY2CwoyJDKfimKewVWTsuwz6Gz0axaV/aQIWJFW9vUJjgvaYrFiSNQ9b+cStRKWbzSGj/l6wquiFJ1ar1hnUzIoGbDE2JPbujW2GoXZQ1UhEQ22rdmE5jtMmBAmxB1kA
DKIM-Signature: a=rsa-sha256; bh=katpWzNbiIemNQ1k7t2B2caeXTOm0QsEGAl82b8aVAc=; 
 c=relaxed/relaxed; d=pixelcluster.dev; h=From;
 s=ovhmo-selector-1; t=1796035986; v=1;
 b=jsTNuxt0xvReFG2nc2gtSaDYAkeZNahMUAauxNlWqbAFNXCAH4Nt+ISbHWJpKwI1/s2kh0kR
 lU/nw7eczp8sqdTKLItVpfwqvPMkR287of3EJFWLt57J1r33xspEkQ61L2TXrdyNJagxL+SlrE5
 7j/K7M19ejXi174luzcl5Wzm09zwSbtpJYgUnuABf6pMu2NZeJEGiCLXJA6Ja2WHFMSei7Gn0JP
 jmzc1B9n7So2Fh5kI5PaAev9YRi2bNuEtJ8D9QI0jEk6BTQNzarTlB7AWIoLSfSUjydewQ/JbHy
 xzw3Tmf9e/K2BtbAXzZdp2XhFQP/QiRsu8mNu33vMk+EA==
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

On Sunday, 29 November 2026 16:44 =E5=AE=8B=E6=B2=9B=E6=B3=BD wrote:
> Cover allocation pressure when the only evictable buffer object's
> reservation lock is held by another thread. Fill the mock VRAM manager
> with one unpinned BO and initialize the requesting BO in system memory.
>=20
> Coordinate the lock holder with completions. With no ww acquisition
> ticket and the default allocation flags, check that ttm_bo_validate()
> returns -ENOMEM while both resources, their memory types, manager usage,
> and bytes_moved remain unchanged. Release and join the holder, then
> repeat the same validation and check that eviction and allocation
> succeed. Join the worker before destroying either BO on every exit path.
>=20
> This covers reservation-lock contention without changing the mock move
> implementation or production behavior.
>=20
> AI assistance: OpenAI Codex generated this test and description, traced
> the existing error and cleanup paths, and orchestrated the build and
> KUnit validation. The task was to test a sole busy eviction candidate,
> check the public errno and unchanged resources, and verify success after
> clearing the busy condition. Human review and DCO certification remain
> the submitter's responsibility.

Meh. I assumed that someone who had the decency to ask whether the todo
item was free wouldn't just throw the task at an LLM. :/

I'd rather keep the todo items for human contributors looking to learn
about TTM.

Natalie




