Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56DF606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 18:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fireburn-co-uk.20260707.gappssmtp.com header.i=@fireburn-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=I5c8O1Um
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5182410E328;
	Fri,  4 Dec 2026 18:38:48 +0000 (UTC)
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com
 [74.125.224.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D4F010E328
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 18:38:42 +0000 (UTC)
Received: by mail-yx1-f49.google.com with SMTP id
 956f58d0204a3-67da62357acso1561290d50.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 10:38:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409521; cv=none;
 d=google.com; s=arc-20260327;
 b=kPEiUflXc0yE2B7QzvUZdilTRY+x8h3fW3WyZkCJKJyRmsiBQvTwgJ2FMGBsgKh9Px
 Ng5at8+A+KHcRI8j056CPBaGtwon1oEUaEqOZSL5m5+No1+aF5m3rFPizuroW4x4cn1L
 f5rekKMB+wHjE3G/drnfX5wc8bGKWfjk7S6//VzbS5p+lv0HQjLirMQZW3/gw1T2R3wD
 oDWV0fATPS9MWqv8gI8kFD4QyEd0C8VBbEgq3Jvp1m1W4S7R/Sn7JiLJVGFnyLss+meU
 sEVzecdANefFajsCvzach3hyJbdFraA+tJlPXXP4uJJaE0avnKisASxYbSLIYsNnCY6G
 6DbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=0ZAE9QSYsn0n5UUK6fMaUdR0WMS5jG2M4Z3zM7NHt2I=;
 fh=s4nn7GDiuPOG17Su3nRhXhuyOG9iO6o9PL2cCgSBvsA=;
 b=dsbdOwkXA2H2advmllyFw8jPFdHGzHJ6s7Ra2VZAgvjnm6uWqZSwVEYhxkUm6ptZdM
 X9zFfaxpwQe203DR6WV7bqxmwZbDsb9GQQa0K/Ojx7KPGQsWsJl3DjpBmCPcUd5YoAYD
 wqvz+jocJQElOx9Rmz/jAOsshmUV1/XUOOqGBWzJfFu9DuxqhTp4WXbvNDlTAyDzvgKy
 a8APnCe06Os0aV3RuO11o+dikh4JxrlN3Frhm8btLLebJWQSrJn+C4v9Yp0nd+rBkcMu
 f+dX3IHypCDPawYQlPH5+XNeEaAQ3JE/LrRuYZBRFhT3XmH1+NHTiEpPaw/HeKfw0h7/
 xJgQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fireburn-co-uk.20260707.gappssmtp.com; s=20260707; t=1796409521; x=1797014321;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0ZAE9QSYsn0n5UUK6fMaUdR0WMS5jG2M4Z3zM7NHt2I=;
 b=I5c8O1Um+R+zd4jqB2cgpAyP0FfAF4uINYSx/5zYt6wWkIpqbyhp/LiH+kDBwGJyxx
 fQ+YyWX010SzQGwerf79cHQ/nF2gOhPo5GpftuFSKlWNTLOj1zh+cP4mL5Ff/Idx7lMC
 yJCosZtOq575rKnZ6SgUG5mYK1EAZjyXHtF781VV6NPkcngPnIZwVfMHR5MdkmjDiHb5
 4tfEL/i9DV4tXBRra+dWlk15yuxLXvEa6rZLqXy97O1T0Jr/vGN3SGT/lmWyAQuO1fzS
 K7XBJYT+YSUk02PrJrywUg7L84WLni1V8DkqyVxZWQeX/OrGY8Oz55hfxJfVyf0dgfFN
 zsJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796409521; x=1797014321;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=0ZAE9QSYsn0n5UUK6fMaUdR0WMS5jG2M4Z3zM7NHt2I=;
 b=bVmgO7v1MTDWQI8ipMLaRy+wjPpanEjeZqbtf8THKmWpvjRIgCE/DHT8EsLMPAll7q
 1XkKb9KBv5s1UOcVMghzPfML+Tmt+wKeRfgyC9y8IVzNHv5lcVkOaa5LsrWTJ3RMZFev
 P8NoaEy01BkJmK6+06NPf3is/iI6ux9XnMwi6ElihRR4f3tZmR9mICu+gcPiN5CguMkA
 4zudoJS+Dh8BHdhPwfQgKbf13Dl4pR3Zx2xANrX8GrwBlYpGoanNoxWpHfJcYhmZ+UKe
 R2hDxYZ1psBrMZrqAmJAhH58kAKtFcMs20g0GlD64DZzWh/J10rVnADl2T8N3FstawkD
 SASg==
X-Forwarded-Encrypted: i=1;
 AL+hErEMx5NMIO1+JW0Jg4sgqtxs/8oBa/l2Br/sGSmty/Jli76gV20uAgm9/Kjw/VSaKrjshQxj7p7paNc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGHCCyANr0T/HUd8RXFOo4d1GcdrMJutQJAoGlizmmMQzO4wCDg
 OhYDWuDFAqKASMVCVofmk0qoTxqhiFVdcX+FYSrZh9NpPGSEiCpnSAgLn7taCFGfglPAohP2+8t
 p0uXDZrKPsoOH4LQf1O8AB4JgwxMGK0U99rmE7Mrq
X-Gm-Gg: AZFdTZfmqLE9Y2I+BPcxzZjvV1ws4BlkCSKicmuIu6bvJVnozHDJ5EakJByc0kQwrJN
 yY4LM1iCcHj7C9DI+v+HxRHiBtbV6uGwtjU04ZFrPOzDlAKWiK5Ou3v0h8yVKlOt5Uojpwhymzt
 GtVT8yncTqmrfSs+PcalMQh/WDFz7TUVzfZSSwpJ7tEe7eUxuHKBw4ISaj7rJB5r3JR/vsj84BM
 VtbYj7t8MmnfjP+Xve/TSqxNmln6ngggDPVe0WSd1MWv2i3/335ebZPLz/sS1IKCuwAbRrzd8CR
 5YgRgAOeP7eSipHG5FhAxXEw6wGLg/BHa7KabJoS5Ny/C/TaE2KRFDCzG1p7ZKGhKw1UYvnzLva
 sQihU8K5NaFLcff73HSYXPCbf7ZV1/rNGIYsHQQwhxC9pQbGZhJgq/SG+CrcHa1xAwRf6qEDCNw
 4tyTfM2j0VmlrS1LKQRgQ57dia/KY=
X-Received: by 2002:a05:690e:a48:b0:67d:b751:650e with SMTP id
 956f58d0204a3-67f7244da8bmr1635199d50.41.1796409520716; Fri, 04 Dec 2026
 10:38:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <bab6715232584f339b9bebc635bc139f@jakemp.com>
 <4f52a2b91dce45d7854230807cc67ed2@jakemp.com>
 <CAHbf0-E5pRA0b_ryB8rHAdMO7oFbQ2NLcd=fpMJisK1Cy39iJg@mail.gmail.com>
 <d342a123950f4510bb06c583678066ea@jakemp.com>
In-Reply-To: <d342a123950f4510bb06c583678066ea@jakemp.com>
From: Mike Lothian <mike@fireburn.co.uk>
Date: Fri, 4 Dec 2026 18:38:29 +0000
X-Gm-Features: Aa3M54p8o_tyLbEkxYo0N9Xhi3vOUOUkKpMiXADLQdjkg37Qh41iTHlqZBiMdtU
Message-ID: <CAHbf0-HH+r47O_FY2-5+pGn4y+SCM=B0xnqEUEK4-+YZ4eMb8Q@mail.gmail.com>
Subject: Re: Vino Driver - J A Kemp Ref: K41139GB JGL/CKS [JAK-DMS.FID7490692]
To: Andrew Bateman <Andrew.Bateman@synaptics.com>, rahul.patel@synaptics.com, 
 eric.stauffer@synaptics.com, neeta.shenoy@synaptics.com, 
 munjal.shah@synaptics.com
Cc: Michal.Lukaszek@synaptics.com, yiming.shen@synaptics.com, 
 chiaki.ishii@jp.synaptics.com, ipdocs@synaptics.com, cso@jakemp.com, 
 JLeeming@jakemp.com, hassane.el-khoury@onsemi.com, Krystal.Heaton@onsemi.com, 
 investor@onsemi.com, Joe Brockmeier <jzb@lwn.net>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Dave Airlie <airlied@gmail.com>, 
 Edward Meintzer <emeintzer@openinventionnetwork.com>, 
 Keith Bergelt <kbergelt@openinventionnetwork.com>, 
 Raffi Gostanian <rgostanian@openinventionnetwork.com>,
 raffi@openinventionnetwork.com, rebeccarumbul@rustfoundation.org, 
 Maling list - DRI developers <dri-devel@lists.freedesktop.org>, 
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Content-Type: multipart/alternative; boundary="0000000000005a8c590661d32ff9"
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,LOTS_OF_MONEY,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000005a8c590661d32ff9
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Synaptics

I'm writing to ask you to reconsider your position on Vino before I start
challenging your patents

You've made it clear you won't license GB2484736 and GB2485613, the two
patents you say Vino infringes. I don't believe either of them are valid,
and I'm preparing to challenge both at the UK Intellectual Property Office

Before I do that, I'm giving you one final chance to let Vino go ahead in
full

In my opinion Vino adds value to your products. It lets people use the
DisplayLink docks they've already bought on Linux, natively, without an
out-of-tree driver. That sells your hardware, it doesn't compete with it

It doesn't give your competitors anything they couldn't get for themselves.
Anyone with a dock and a USB analyser could do what I've done, and Vino
only talks to your hardware

It would also stop the damage being done to your reputation in the
open-source world, which judging by the coverage on LWN and Phoronix, and
their comments, it's already been considerable

Please think about what's at stake. If the two patents are revoked, they're
gone for everyone, not just for me. In my view that alone would
"eviscerate" the competitive edge they're meant to protect. Letting a
hobbyist's open-source driver go ahead costs you far less

As for your demands for $25,000, rising by $25,000 every week, I don't
believe they would be legal or enforceable here in the UK. But I'd much
rather get back to improving Vino than spend my time on a court case, and I
expect you'd rather not have one either

With onsemi's acquisition due to complete next year, this seems like a good
moment to reset your relationship with the Linux community

All I'm asking for is a written commitment that Synaptics won't pursue
Vino, or the people who develop and use it, under these two patents, for
example a royalty-free licence or a covenant not to sue

If I haven't heard from you by Friday 18 December, I'll go ahead with the
challenge

The story so far is at https://vino.fireburn.co.uk. The code is back up at
https://github.com/FireBurn/Vino, with a full kernel tree on the vino
branch at https://github.com/FireBurn/linux/tree/vino. Most of the driver
is there. The only parts I've held back are the bits you've taken issue wit=
h

Cheers

Mike

On Wed, Oct 14, 2026 03:58 PM, Clive So <cso@jakemp.com> wrote:

> Dear Mr Lothian
>
> Thank you for your prompt reply.
>
> Yours sincerely
>
> Clive So
>
>
> Clive So
> Partner, European and UK Patent Attorney
> UPC Representative
> For J A Kemp LLP
>
> DD:+44 20 3077 8659
> T: +44 20 3077 8600
> E: cso@jakemp.com
> W: jakemp.com
>
> J A Kemp LLP
> 80 Turnmill Street
> London
> EC1M 5QU
>
>
>
> -----Original Message-----
> From: Mike Lothian <mike@fireburn.co.uk>
> Sent: 14 October 2026 12:20
> To: Clive So <cso@jakemp.com>
> Cc: chiaki.ishii@jp.synaptics.com; ipdocs@synaptics.com;
> yiming.shen@synaptics.com; Andrew.Bateman@synaptics.com; John Leeming <
> JLeeming@jakemp.com>; dri-devel@lists.freedesktop.org;
> gregkh@linuxfoundation.org; emeintzer@openinventionnetwork.com;
> kbergelt@openinventionnetwork.com; rgostanian@openinventionnetwork.com;
> raffi@openinventionnetwork.com; airlied@gmail.com; Linux Kernel Mailing
> List <linux-kernel@vger.kernel.org>
> Subject: RE: Vino Driver - J A Kemp Ref: K41139GB JGL/CKS
> [JAK-DMS.FID7490692]
>
> Dear Mr So
>
> Vino Driver - Your Ref: K41139GB JGL/CKS
>
> I acknowledge receipt of your letter of 14 October 2026 and the copies
> of GB2484736 and GB2485613.
>
> I am an individual hobbyist developer and I am not legally
> represented. I set out my position briefly below. I do not accept that
> any act of mine infringes either patent, and all my rights are
> reserved
>
> 1. Domicile
>
> I am domiciled in Scotland, not England and Wales. Under Schedule 4 to
> the Civil Jurisdiction and Judgments Act 1982, a person domiciled in
> Scotland is to be sued in Scotland. I would therefore expect any
> proceedings your client may contemplate against me to be brought in
> the Court of Session, and I would contest any attempt to bring them
> elsewhere
>
> 2. Validity
>
> Your letter states that it is irrelevant whether the inventions are
> "easy" or familiar so long as the patents remain in force. I do not
> agree. Invalidity is a complete defence to an infringement claim
> (section 74(1)(a) of the Patents Act 1977), and any claim would be met
> with a counterclaim for revocation under section 72
>
> The UK IPO's own Section 17 search reports are instructive:
>
> - GB1017882.0 (GB2484736), search dated 22 February 2011: seven
> documents (EP1975916, US2009/074052, EP0653727, WO99/57908,
> JP2002135593, US7197190 and US2008/049041) were each cited as category
> X against claims 1-4 and 6-9 as filed.
>
> - GB1019766.3 (GB2485613), search dated 22 March 2011: six documents
> (EP0847203, US2006/0130103, WO98/26606, EP0782345, US2008/0298463 and
> US6088395) were each cited as category X against every claim as filed,
> claims 1-10.
>
> In both cases the independent claims as filed contained no network or
> transport limitation. The claims were granted only after being amended
> to add delivery of the display data over a "general-purpose data
> network" (and, for GB2485613, a "transport protocol" with an
> "unpackaging" step). That added feature was not new. The patents' own
> description admits that connecting an additional display to a computer
> over USB was already common practice. It was also disclosed well
> before the 2010 filing dates, for example in the RFB/VNC protocol
> specification (January 1998), which delivers position-tagged
> rectangular framebuffer updates over "any reliable transport". Prior
> art not considered during prosecution also discloses the
> compressed-frame-buffer and Haar-coded tile features, including
> US5835082 (priority 1994) and US6272180 (priority 1997). I have a
> fuller analysis and will rely on it if necessary
>
> I would add that the methods claimed are performed by the display
> control device itself, i.e. your client's own DisplayLink hardware,
> purchased lawfully by its users
>
> 3. Open Invention Network
>
> Synaptics Incorporated is an OIN licensee, and I am also an OIN
> licensee (since 17/08/2026). I understand your client takes the
> position that the OIN licence does not extend to the DisplayLink
> patents. The OIN licence defines "Affiliate" as any person that "now
> or in the future" is a Subsidiary of the licensee, and "Your Patents"
> as patents under which the licensee "or any of Your Affiliates" has at
> any time during the Capture Period the right to grant licences.
> DisplayLink became part of Synaptics in July 2020. Please identify the
> specific provision, or any Limitation Election made by your client
> (with its date), on which your client relies to exclude these patents
>
> Finally, I note your letter makes no specific request of me other than
> acknowledgment of receipt. If your client has a specific proposal, I
> remain open to discussing a sensible resolution, as I have said to
> your client previously
>
> Yours sincerely
>
> Mike Lothian
>
>
> On Wed, 14 Oct 2026 at 11:22, Clive So <cso@jakemp.com> wrote:
> >
> > Dear Mr Lothian
> >
> >
> >
> > Copies of the two patents mentioned in my letter below were missing =E2=
=80=93
> these are now attached.
> >
> >
> >
> > Yours sincerely
> >
> >
> >
> > Clive So
> >
> >
> >
> > Clive So
> > Partner, European and UK Patent Attorney
> > UPC Representative
> > For J A Kemp LLP
> >
> >
> >
> > DD: +44 20 3077 8659
> > T: +44 20 3077 8600
> > E: cso@jakemp.com
> > W:jakemp.com J A Kemp LLP
> > 80 Turnmill Street
> > London
> > EC1M 5QU
> >
> >
> >
> >
> > From: Clive So
> > Sent: 14 October 2026 11:16
> > To: 'mike@fireburn.co.uk' <mike@fireburn.co.uk>
> > Cc: 'chiaki.ishii@jp.synaptics.com' <chiaki.ishii@jp.synaptics.com>; '
> ipdocs@synaptics.com' <ipdocs@synaptics.com>; 'yiming.shen@synaptics.com'
> <yiming.shen@synaptics.com>; 'Andrew.Bateman@synaptics.com' <
> Andrew.Bateman@synaptics.com>; John Leeming <jleeming@jakemp.com>
> > Subject: Vino Driver - J A Kemp Ref: K41139GB JGL/CKS
> [JAK-DMS.FID7490692]
> >
> >
> >
> > Dear Mr Lothian
> >
> >
> >
> > Vino Driver
> >
> > Our Ref: K41139GB JGL/CKS
> >
> > Please find attached our letter concerning your Vino Driver project.
> >
> >
> >
> > Kindly acknowledge receipt.
> >
> >
> > Yours sincerely
> >
> >
> >
> > Clive So
> >
> > J A Kemp LLP is a Limited Liability Partnership, registered in England
> and Wales (registered number OC427581) and regulated by IPReg. Our
> registered office is at 80 Turnmill Street, London EC1M 5QU, UK. Our use =
of
> the word =E2=80=98partner=E2=80=99 refers to a member of J A Kemp LLP. Th=
is email and any
> earlier email in this chain, including any attachments, are confidential
> and may be subject to legal professional privilege. We do not authorise
> reading, copying or use by anyone other than the intended recipient. If y=
ou
> have received any emails from J A Kemp in error, please do not copy or
> disclose them but email us immediately at mail@jakemp.com or telephone us
> on + 44 20 3077 8600.
> >
> >
> J A Kemp LLP is a Limited Liability Partnership, registered in England an=
d
> Wales (registered number OC427581) and regulated by IPReg. Our registered
> office is at 80 Turnmill Street, London EC1M 5QU, UK. Our use of the word
> =E2=80=98partner=E2=80=99 refers to a member of J A Kemp LLP. This email =
and any earlier
> email in this chain, including any attachments, are confidential and may =
be
> subject to legal professional privilege. We do not authorise reading,
> copying or use by anyone other than the intended recipient. If you have
> received any emails from J A Kemp in error, please do not copy or disclos=
e
> them but email us immediately at mail@jakemp.com or telephone us on + 44
> 20 3077 8600.
>
>
>

--0000000000005a8c590661d32ff9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Hi Synaptics<br><br>I&#39;m writing to ask you to re=
consider your position on Vino before I start challenging your patents<br><=
br>You&#39;ve made it clear you won&#39;t license GB2484736 and GB2485613, =
the two patents you say Vino infringes. I don&#39;t believe either of them =
are valid, and I&#39;m preparing to challenge both at the UK Intellectual P=
roperty Office<br><br>Before I do that, I&#39;m giving you one final chance=
 to let Vino go ahead in full<br><br>In my opinion Vino adds value to your =
products. It lets people use the DisplayLink docks they&#39;ve already boug=
ht on Linux, natively, without an out-of-tree driver. That sells your hardw=
are, it doesn&#39;t compete with it<br><br>It doesn&#39;t give your competi=
tors anything they couldn&#39;t get for themselves. Anyone with a dock and =
a USB analyser could do what I&#39;ve done, and Vino only talks to your har=
dware<br><br>It would also stop the damage being done to your reputation in=
 the open-source world, which judging by the coverage on LWN and Phoronix, =
and their comments, it&#39;s already been considerable<br><br>Please think =
about what&#39;s at stake. If the two patents are revoked, they&#39;re gone=
 for everyone, not just for me. In my view that alone would &quot;eviscerat=
e&quot; the competitive edge they&#39;re meant to protect. Letting a hobbyi=
st&#39;s open-source driver go ahead costs you far less<br><br>As for your =
demands for $25,000, rising by $25,000 every week, I don&#39;t believe they=
 would be legal or enforceable here in the UK. But I&#39;d much rather get =
back to improving Vino than spend my time on a court case, and I expect you=
&#39;d rather not have one either<br><br>With onsemi&#39;s acquisition due =
to complete next year, this seems like a good moment to reset your relation=
ship with the Linux community<br><br>All I&#39;m asking for is a written co=
mmitment that Synaptics won&#39;t pursue Vino, or the people who develop an=
d use it, under these two patents, for example a royalty-free licence or a =
covenant not to sue<br><br>If I haven&#39;t heard from you by Friday 18 Dec=
ember, I&#39;ll go ahead with the challenge</div><div dir=3D"auto"><br></di=
v><div dir=3D"auto">The story so far is at <a href=3D"https://vino.fireburn=
.co.uk">https://vino.fireburn.co.uk</a>. The code is back up at <a href=3D"=
https://github.com/FireBurn/Vino">https://github.com/FireBurn/Vino</a>, wit=
h a full kernel tree on the vino branch at <a href=3D"https://github.com/Fi=
reBurn/linux/tree/vino">https://github.com/FireBurn/linux/tree/vino</a>. Mo=
st of the driver is there. The only parts I&#39;ve held back are the bits y=
ou&#39;ve taken issue with<br><br>Cheers</div><div dir=3D"auto"><br></div><=
div dir=3D"auto">Mike</div><br><div class=3D"gmail_extra"><div>On Wed, Oct =
14, 2026 03:58 PM, Clive So &lt;<a href=3D"mailto:cso@jakemp.com" target=3D=
"_blank" rel=3D"noreferrer">cso@jakemp.com</a>&gt; wrote:<br><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;p=
adding-left:1ex"><div>Dear Mr Lothian<br>
<br>
Thank you for your prompt reply.<br>
<br>
Yours sincerely<br>
<br>
Clive So<br>
<br>
<br>
Clive So<br>
Partner, European and UK Patent Attorney<br>
UPC Representative<br>
For J A Kemp LLP<br>
<br>
DD:+44 20 3077 8659<br>
T: +44 20 3077 8600<br>
E: <a href=3D"mailto:cso@jakemp.com" target=3D"_blank" rel=3D"noreferrer">c=
so@jakemp.com</a><br>
W: <a href=3D"http://jakemp.com" target=3D"_blank" rel=3D"noreferrer">jakem=
p.com</a><br>
<br>
J A Kemp LLP<br>
80 Turnmill Street<br>
London<br>
EC1M 5QU<br>
<br>
<br>
<br>
-----Original Message-----<br>
From: Mike Lothian &lt;<a href=3D"mailto:mike@fireburn.co.uk" target=3D"_bl=
ank" rel=3D"noreferrer">mike@fireburn.co.uk</a>&gt;<br>
Sent: 14 October 2026 12:20<br>
To: Clive So &lt;<a href=3D"mailto:cso@jakemp.com" target=3D"_blank" rel=3D=
"noreferrer">cso@jakemp.com</a>&gt;<br>
Cc: <a href=3D"mailto:chiaki.ishii@jp.synaptics.com" target=3D"_blank" rel=
=3D"noreferrer">chiaki.ishii@jp.synaptics.com</a>; <a href=3D"mailto:ipdocs=
@synaptics.com" target=3D"_blank" rel=3D"noreferrer">ipdocs@synaptics.com</=
a>; <a href=3D"mailto:yiming.shen@synaptics.com" target=3D"_blank" rel=3D"n=
oreferrer">yiming.shen@synaptics.com</a>; <a href=3D"mailto:Andrew.Bateman@=
synaptics.com" target=3D"_blank" rel=3D"noreferrer">Andrew.Bateman@synaptic=
s.com</a>; John Leeming &lt;<a href=3D"mailto:JLeeming@jakemp.com" target=
=3D"_blank" rel=3D"noreferrer">JLeeming@jakemp.com</a>&gt;; <a href=3D"mail=
to:dri-devel@lists.freedesktop.org" target=3D"_blank" rel=3D"noreferrer">dr=
i-devel@lists.freedesktop.org</a>; <a href=3D"mailto:gregkh@linuxfoundation=
.org" target=3D"_blank" rel=3D"noreferrer">gregkh@linuxfoundation.org</a>; =
<a href=3D"mailto:emeintzer@openinventionnetwork.com" target=3D"_blank" rel=
=3D"noreferrer">emeintzer@openinventionnetwork.com</a>; <a href=3D"mailto:k=
bergelt@openinventionnetwork.com" target=3D"_blank" rel=3D"noreferrer">kber=
gelt@openinventionnetwork.com</a>; <a href=3D"mailto:rgostanian@openinventi=
onnetwork.com" target=3D"_blank" rel=3D"noreferrer">rgostanian@openinventio=
nnetwork.com</a>; <a href=3D"mailto:raffi@openinventionnetwork.com" target=
=3D"_blank" rel=3D"noreferrer">raffi@openinventionnetwork.com</a>; <a href=
=3D"mailto:airlied@gmail.com" target=3D"_blank" rel=3D"noreferrer">airlied@=
gmail.com</a>; Linux Kernel Mailing List &lt;<a href=3D"mailto:linux-kernel=
@vger.kernel.org" target=3D"_blank" rel=3D"noreferrer">linux-kernel@vger.ke=
rnel.org</a>&gt;<br>
Subject: RE: Vino Driver - J A Kemp Ref: K41139GB JGL/CKS [JAK-DMS.FID74906=
92]<br>
<br>
Dear Mr So<br>
<br>
Vino Driver - Your Ref: K41139GB JGL/CKS<br>
<br>
I acknowledge receipt of your letter of 14 October 2026 and the copies<br>
of GB2484736 and GB2485613.<br>
<br>
I am an individual hobbyist developer and I am not legally<br>
represented. I set out my position briefly below. I do not accept that<br>
any act of mine infringes either patent, and all my rights are<br>
reserved<br>
<br>
1. Domicile<br>
<br>
I am domiciled in Scotland, not England and Wales. Under Schedule 4 to<br>
the Civil Jurisdiction and Judgments Act 1982, a person domiciled in<br>
Scotland is to be sued in Scotland. I would therefore expect any<br>
proceedings your client may contemplate against me to be brought in<br>
the Court of Session, and I would contest any attempt to bring them<br>
elsewhere<br>
<br>
2. Validity<br>
<br>
Your letter states that it is irrelevant whether the inventions are<br>
&quot;easy&quot; or familiar so long as the patents remain in force. I do n=
ot<br>
agree. Invalidity is a complete defence to an infringement claim<br>
(section 74(1)(a) of the Patents Act 1977), and any claim would be met<br>
with a counterclaim for revocation under section 72<br>
<br>
The UK IPO&#39;s own Section 17 search reports are instructive:<br>
<br>
- GB1017882.0 (GB2484736), search dated 22 February 2011: seven<br>
documents (EP1975916, US2009/074052, EP0653727, WO99/57908,<br>
JP2002135593, US7197190 and US2008/049041) were each cited as category<br>
X against claims 1-4 and 6-9 as filed.<br>
<br>
- GB1019766.3 (GB2485613), search dated 22 March 2011: six documents<br>
(EP0847203, US2006/0130103, WO98/26606, EP0782345, US2008/0298463 and<br>
US6088395) were each cited as category X against every claim as filed,<br>
claims 1-10.<br>
<br>
In both cases the independent claims as filed contained no network or<br>
transport limitation. The claims were granted only after being amended<br>
to add delivery of the display data over a &quot;general-purpose data<br>
network&quot; (and, for GB2485613, a &quot;transport protocol&quot; with an=
<br>
&quot;unpackaging&quot; step). That added feature was not new. The patents&=
#39; own<br>
description admits that connecting an additional display to a computer<br>
over USB was already common practice. It was also disclosed well<br>
before the 2010 filing dates, for example in the RFB/VNC protocol<br>
specification (January 1998), which delivers position-tagged<br>
rectangular framebuffer updates over &quot;any reliable transport&quot;. Pr=
ior<br>
art not considered during prosecution also discloses the<br>
compressed-frame-buffer and Haar-coded tile features, including<br>
US5835082 (priority 1994) and US6272180 (priority 1997). I have a<br>
fuller analysis and will rely on it if necessary<br>
<br>
I would add that the methods claimed are performed by the display<br>
control device itself, i.e. your client&#39;s own DisplayLink hardware,<br>
purchased lawfully by its users<br>
<br>
3. Open Invention Network<br>
<br>
Synaptics Incorporated is an OIN licensee, and I am also an OIN<br>
licensee (since 17/08/2026). I understand your client takes the<br>
position that the OIN licence does not extend to the DisplayLink<br>
patents. The OIN licence defines &quot;Affiliate&quot; as any person that &=
quot;now<br>
or in the future&quot; is a Subsidiary of the licensee, and &quot;Your Pate=
nts&quot;<br>
as patents under which the licensee &quot;or any of Your Affiliates&quot; h=
as at<br>
any time during the Capture Period the right to grant licences.<br>
DisplayLink became part of Synaptics in July 2020. Please identify the<br>
specific provision, or any Limitation Election made by your client<br>
(with its date), on which your client relies to exclude these patents<br>
<br>
Finally, I note your letter makes no specific request of me other than<br>
acknowledgment of receipt. If your client has a specific proposal, I<br>
remain open to discussing a sensible resolution, as I have said to<br>
your client previously<br>
<br>
Yours sincerely<br>
<br>
Mike Lothian<br>
<br>
<br>
On Wed, 14 Oct 2026 at 11:22, Clive So &lt;<a href=3D"mailto:cso@jakemp.com=
" target=3D"_blank" rel=3D"noreferrer">cso@jakemp.com</a>&gt; wrote:<br>
&gt;<br>
&gt; Dear Mr Lothian<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; Copies of the two patents mentioned in my letter below were missing =
=E2=80=93 these are now attached.<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; Yours sincerely<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; Clive So<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; Clive So<br>
&gt; Partner, European and UK Patent Attorney<br>
&gt; UPC Representative<br>
&gt; For J A Kemp LLP<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; DD: +44 20 3077 8659<br>
&gt; T: +44 20 3077 8600<br>
&gt; E: <a href=3D"mailto:cso@jakemp.com" target=3D"_blank" rel=3D"noreferr=
er">cso@jakemp.com</a><br>
&gt; W:<a href=3D"http://jakemp.com" target=3D"_blank" rel=3D"noreferrer">j=
akemp.com</a> J A Kemp LLP<br>
&gt; 80 Turnmill Street<br>
&gt; London<br>
&gt; EC1M 5QU<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; From: Clive So<br>
&gt; Sent: 14 October 2026 11:16<br>
&gt; To: &#39;<a href=3D"mailto:mike@fireburn.co.uk" target=3D"_blank" rel=
=3D"noreferrer">mike@fireburn.co.uk</a>&#39; &lt;<a href=3D"mailto:mike@fir=
eburn.co.uk" target=3D"_blank" rel=3D"noreferrer">mike@fireburn.co.uk</a>&g=
t;<br>
&gt; Cc: &#39;<a href=3D"mailto:chiaki.ishii@jp.synaptics.com" target=3D"_b=
lank" rel=3D"noreferrer">chiaki.ishii@jp.synaptics.com</a>&#39; &lt;<a href=
=3D"mailto:chiaki.ishii@jp.synaptics.com" target=3D"_blank" rel=3D"noreferr=
er">chiaki.ishii@jp.synaptics.com</a>&gt;; &#39;<a href=3D"mailto:ipdocs@sy=
naptics.com" target=3D"_blank" rel=3D"noreferrer">ipdocs@synaptics.com</a>&=
#39; &lt;<a href=3D"mailto:ipdocs@synaptics.com" target=3D"_blank" rel=3D"n=
oreferrer">ipdocs@synaptics.com</a>&gt;; &#39;<a href=3D"mailto:yiming.shen=
@synaptics.com" target=3D"_blank" rel=3D"noreferrer">yiming.shen@synaptics.=
com</a>&#39; &lt;<a href=3D"mailto:yiming.shen@synaptics.com" target=3D"_bl=
ank" rel=3D"noreferrer">yiming.shen@synaptics.com</a>&gt;; &#39;<a href=3D"=
mailto:Andrew.Bateman@synaptics.com" target=3D"_blank" rel=3D"noreferrer">A=
ndrew.Bateman@synaptics.com</a>&#39; &lt;<a href=3D"mailto:Andrew.Bateman@s=
ynaptics.com" target=3D"_blank" rel=3D"noreferrer">Andrew.Bateman@synaptics=
.com</a>&gt;; John Leeming &lt;<a href=3D"mailto:jleeming@jakemp.com" targe=
t=3D"_blank" rel=3D"noreferrer">jleeming@jakemp.com</a>&gt;<br>
&gt; Subject: Vino Driver - J A Kemp Ref: K41139GB JGL/CKS [JAK-DMS.FID7490=
692]<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; Dear Mr Lothian<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; Vino Driver<br>
&gt;<br>
&gt; Our Ref: K41139GB JGL/CKS<br>
&gt;<br>
&gt; Please find attached our letter concerning your Vino Driver project.<b=
r>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; Kindly acknowledge receipt.<br>
&gt;<br>
&gt;<br>
&gt; Yours sincerely<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; Clive So<br>
&gt;<br>
&gt; J A Kemp LLP is a Limited Liability Partnership, registered in England=
 and Wales (registered number OC427581) and regulated by IPReg. Our registe=
red office is at 80 Turnmill Street, London EC1M 5QU, UK. Our use of the wo=
rd =E2=80=98partner=E2=80=99 refers to a member of J A Kemp LLP. This email=
 and any earlier email in this chain, including any attachments, are confid=
ential and may be subject to legal professional privilege. We do not author=
ise reading, copying or use by anyone other than the intended recipient. If=
 you have received any emails from J A Kemp in error, please do not copy or=
 disclose them but email us immediately at <a href=3D"mailto:mail@jakemp.co=
m" target=3D"_blank" rel=3D"noreferrer">mail@jakemp.com</a> or telephone us=
 on + 44 20 3077 8600.<br>
&gt;<br>
&gt;<br>


<div style=3D"border-bottom:1px solid #727272"></div>
<div>
<span style=3D"font-family:Arial;font-size:8pt;color:#006747;margin-top:20p=
x">J A Kemp LLP is a Limited Liability Partnership, registered in England a=
nd Wales (registered number OC427581) and regulated by IPReg. Our registere=
d office is at 80 Turnmill Street, London EC1M 5QU, UK. Our use of the word=
 =E2=80=98partner=E2=80=99 refers to a member of J A Kemp LLP. This email a=
nd any earlier email in this chain, including any attachments, are confiden=
tial and may be subject to legal professional privilege. We do not authoris=
e reading, copying or use by anyone other than the intended recipient. If y=
ou have received any emails from J A Kemp in error, please do not copy or d=
isclose them but email us immediately at <a href=3D"mailto:mail@jakemp.com"=
 target=3D"_blank" rel=3D"noreferrer">mail@jakemp.com</a> or telephone us o=
n + 44 20 3077 8600. </span>
</div>
   =20
<p></p><br></div>
</blockquote></div></div></div>

--0000000000005a8c590661d32ff9--
